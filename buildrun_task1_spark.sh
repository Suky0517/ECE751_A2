# === 配置路径 ===
SPARK_HOME=/opt/spark-3.5.3-bin-hadoop3
HADOOP_HOME=/opt/hadoop-3.3.4

# === 输入输出路径 ===
INPUT=/a2_inputs/smalldata.txt              # 集群提供的样例输入
OUTPUT=/user/$USER/task1_output             # 你的HDFS输出目录

# === 清理旧的输出目录（防止冲突） ===
hdfs dfs -rm -r -f $OUTPUT

# === 编译 Scala 代码 ===
echo ">>> Compiling Task1.scala ..."
scalac -classpath "$SPARK_HOME/jars/*:$HADOOP_HOME/share/hadoop/common/*:$HADOOP_HOME/share/hadoop/mapreduce/*" Task1.scala

# === 打包 jar 文件 ===
echo ">>> Creating Task1.jar ..."
jar cvf Task1.jar Task1*.class

# === 提交 Spark 作业 ===
echo ">>> Running Task1 on Spark cluster ..."
$SPARK_HOME/bin/spark-submit \
  --class Task1 \
  --master yarn \
  --deploy-mode cluster \
  Task1.jar \
  $INPUT \
  $OUTPUT

# === 查看输出结果 ===
echo ">>> Job finished. Displaying results:"
hdfs dfs -cat $OUTPUT/part-* | sort
