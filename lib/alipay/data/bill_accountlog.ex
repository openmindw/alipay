defmodule Alipay.Data.BillAccountlog do
  @moduledoc """
  账单账务明细接口

  支付宝商家账户账务明细查询接口
  """

  @doc """
  支付宝商家账户账务明细查询 -
  [官方文档](https://opendocs.alipay.com/open-v3/alipay.data.bill.accountlog.query){:target="_blank"}

  为方便商户快速查账，支持商户通过本接口获取支付宝商家账户的账务明细记录。

  ## 参数说明

  - `start_time` - 账务流水创建时间的起始范围。只能查询一年内的记录。精确查询不需要指定
  - `end_time` - 账务流水创建时间的结束范围。与起始时间间隔不超过31天。查询结果为起始时间至结束时间的左闭右开区间。精确查询不需要指定
  - `alipay_order_no` - 支付宝订单号，通过支付宝订单号精确查询相关的流水明细，商户订单号与支付宝订单号互斥
  - `merchant_order_no` - 商户订单号，通过商户订单号精确查询相关的流水明细，商户订单号与支付宝订单号互斥
  - `page_no` - 分页号，从1开始
  - `page_size` - 分页大小1000-2000，默认2000
  - `trans_code` - 账务的类型代码，特殊场景下使用
  - `agreement_no` - 协议授权码，特殊场景下使用
  - `agreement_product_code` - 协议产品码。特殊场景下使用
  - `bill_user_id` - 指定用户做账单查询
  - `open_id` - 用于标记支付宝用户在应用下的唯一标识

  ## 示例

      queries = [
        start_time: "2024-01-01 00:00:00",
        end_time: "2024-01-31 23:59:59",
        page_no: "1",
        page_size: "2000"
      ]

      Alipay.Data.BillAccountlog.query(YourApp.AppCodeName, queries)
  """
  @spec query(Alipay.client(), Alipay.queries()) :: Alipay.response()
  def query(client, queries) do
    client.get("/v3/alipay/data/bill/accountlog/query", query: queries)
  end
end
