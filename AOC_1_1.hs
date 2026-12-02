
import Data.List (sort, sortBy, group)
import Data.Ord (comparing)

main :: IO ()
main = do
    file <- readFile "AOC_1.txt"
    print . solve $ file

solve :: String -> Int
solve =  foldr1 (*) . map head . take 3 . reverse . sortBy (comparing length) . group . sort . map read . lines