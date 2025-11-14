import org.apache.spark.{SparkContext, SparkConf}
// 找出给每部电影打最高分的用户

// please don't change the object name
object Task1 {
  def main(args: Array[String]) {
    val conf = new SparkConf().setAppName("Task 1")
    val sc = new SparkContext(conf)

    val textFile = sc.textFile(args(0))

    val output = textFile.flatMap(line => {
      val tokens = line.split(",")
      val movie = tokens(0)
      val ratings = tokens.drop(1)

      val non_empty_ratings = ratings.filter(_.nonEmpty).map(_.toInt)
      val maxRating = non_empty_ratings.maxRating

      val maxRatingUsers = ratings.zipWithIndex
        .filter{ case (r, _) => r.nonEmpty && r.toInt == maxRating }
        .map{ case (_, idx) => (idx+1).toString }

      movie + "," + maxRatingUsers.mkString(",")
    })

    output.saveAsTextFile(args(1))
  }
}
