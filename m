Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30EE3606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:31:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dHYDqG60;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hq0zx9sP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8F5D010ED2E;
	Mon, 30 Nov 2026 08:31:14 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E59A210ED2E
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:31:02 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU5GO9M1808493
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:30:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Cez4rn4/SgeUh4nkcUN+YC/OP7M2ZbZ/zMrB7hkwmDQ=; b=dHYDqG60TvKuzC7b
 VsdDL1aA+CZh8mZdX+sI0yPzAiuqtcRhsgFOdlH6u5eczsJaVYxbpfWExGrUgG2j
 +JdKhMn6FGuzxmMrXpp9JBcuRKs5mW2+KuTSu1KzpgvdjyWEI+n8AJc9hYN4dcj1
 74ENqBW9jRj//RF6eaXuRFFPYY/OyLrzWCa2p1YP1bQAHZVKsO4ql1O15KPEgpq3
 421pdzXu8f3cNFOIL2UuoPS8zKZJA/QLCXv/yOuCKUHBR2Z8jRFRkx6XjgUq6hOP
 ARTFgxpd/HY2PEzvjiLKWoQUOln1fHMLCeQVyVcd6iMnz50CRafjOaOF4ut939S5
 n0VZKQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q1u5d51-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:30:52 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b427e5a37dso8513884a91.2
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 00:30:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796027451; x=1796632251;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Cez4rn4/SgeUh4nkcUN+YC/OP7M2ZbZ/zMrB7hkwmDQ=;
 b=Hq0zx9sPZIO+yQBEh7tnhY9X8PEbiBwPv18xh9kqbw3qhhSGCJs02Wq+dRB3ceXIWR
 BRhFePN/SqLS3FHlh6oHRq76uPneRc4bzmJw2xM+B6QTkDJ5gD42LAyzAgUjwI8RcevO
 I/PcJwQfjScyERqvj/6LBz3x06zlYhWS28CcWCXlvR7uiPKpDCZrH30jW9CWQLAl0VuB
 9cIs6/zxqeVDIqN3MeDctjdGQd2ARAJW/yWK9FdUxxJqvUY15428pXjTNimIrjkQyPGd
 INv+F0gZNSM+laQznKi8h8I+8w4kwhXNjfM38y9nFtles5b1qdEnZ4wtZRYcENULFs1n
 BWhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796027451; x=1796632251;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Cez4rn4/SgeUh4nkcUN+YC/OP7M2ZbZ/zMrB7hkwmDQ=;
 b=BDCMawv5ThvOa0uBNdqXLPoOw9nzdinQj2mc+glWH1rdkDVZj6J8uUD3MysOlqbNo7
 kphrlkLkgVhTZFHXggs/enrNY4lf01QmED6zUQNOOamt8+9St7fCNAQcE8ObdRQ85T13
 6ptF96sMSejGLkfqIgbgYHA3d1FTgtIsSz9W1SkGbIWZpJiQfLpS6hHjzoKj2VZXwg1q
 i8GWx1ovSadjB+jwZY3ko1NE4k44v21QTgm6jJIcDR8a1P/g9SA8HWffA6SPE3uvADa7
 oqD9GvSKg+6dvwtuSEyaY2CuTimTXKg0AogFkOQsch6Oyua9hKHtYo/bDsQT61JJAlbb
 XzUQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF9oBPqzlmD/RSBo4fQX0H0zHZ+5d9qEdha3/WTHeIsc8f91w9kssfH9dwN7IMjHicBKn2CRhjc0c0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z90Tnn4cLr1Gd1BNXyvzZpETFaC/NQGEJt1+WnJHaTyhqp1nkCm
 +Qhg3RxP4kmPxMuGLL+LYqRxCad5Al9CsVgEgRHYpbtaIgB0yEBc4Vo12PKRxfumsLY+CsnllA2
 uvKOncqWyO3lb9A9o+MMTN7t6hXA3ZZ00OHlIE4uBle7H5d4dCUs0Puq2iaKWUGWNLWutX+U=
X-Gm-Gg: AZFdTZefsNOtDGbdlXqK5SQDq50RrLbtwYuaZoxLdmvBEmsBRstuc6hCQmLgzAJtRBd
 dbCpt4GSl+nYeIKSoC1QuqZ+rY67u8Ifyz6mJVG2UHPl556T1YLQCwgbNZOLrVAiGXmVm7a3UZ0
 OJ8IiTwRSNdElZbuun8IPnhW9RZOp9re600PxILf6WKCkkZqz41uoPdRCtzfo47GUNsgs5hPb9a
 2qR8nia5I+8uTHRyMIvwO9wXwiPHr5TX8wsh4f5/FRssx8dbEqmk+Xjx0P/6MauGyAPhVgydnrX
 rXXC9LBuuv10ERW4IgAjdYkbSoz7VhrJAnBAq0rbBM656e8mUjcnXBB19WLPaLBkGq6uSpcja8e
 ye6ezIH3Otd8jL066crlXqR4ZARBNxjOe10D0OtJno6JO2Ku5YmRV3zL6VDGkvMnO6siAyjmsk6
 ur
X-Received: by 2002:a17:90a:e705:b0:3a7:f4d:b23d with SMTP id
 98e67ed59e1d1-3b41c97ca8fmr30051710a91.52.1796027451428; 
 Mon, 30 Nov 2026 00:30:51 -0800 (PST)
X-Received: by 2002:a17:90a:e705:b0:3a7:f4d:b23d with SMTP id
 98e67ed59e1d1-3b41c97ca8fmr30051684a91.52.1796027450842; 
 Mon, 30 Nov 2026 00:30:50 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b495035339sm38465780a91.0.2026.11.30.00.30.47
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 00:30:50 -0800 (PST)
Message-ID: <6f4a51b1-a9be-40a5-9961-da2a786656e4@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:00:46 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] misc: fastrpc: fix use-after-free of fastrpc_user in
 dma-buf ops
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
 Srinivas Kandagatla <srini@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261130045227.4150363-1-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261130045227.4150363-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfX6devLfcyW0+c
 1vZR2+fg+OK7yjhKQghJfGxvJ9l3pQ4MDtPul5RH4Ro5QGR0hWfPxhxsxMwg2Zlv056XrpTLRUc
 EK00MBY8k5eoEfdN0N6x2r1Yf84kt1eEqTRFQ9t7HuXLQC9+Z8SUjdcJnyWfhz/Q7qFdOkWvHkf
 7UPWPtcO7r77ssLHQuVRKYuafJ69sTgzrtCk3qPCL5Qkp0Wfj8eYO9LtEblN9D0n4chimfVRkyW
 jt4WyZnluG+4xkTFTp+MTjD3Ljn3UM98R6hGNp6k5e7o4H0cF9dMPi8FtTUixAczioXCBj0Jt02
 fVbhztZU7aB8MJqWYnMZBS9ONT+VC7/sKUaND5Hhad1/dMRzkRzdslbH2VQPpQIWah1EyfTk8Xo
 hTsH3BCyn8cCgPNq1Whfo/xHUKsMuPgOWsWFIr+XV/PmevjIaTRARmkpqPT4j13cr8ksFc5TpJV
 RAc3qpi/A9djpl6KwVg==
X-Authority-Analysis: v=2.4 cv=Dv3Da2/+ c=1 sm=1 tr=0 ts=6b0d343c cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=iCSWBTg4hsONGXlMuvYA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfX3cWMi21wDmPL
 J69jEOC6ta34CoVprsgqi1XR/jlCkdlrn1Yc6DM3W45yyKnHQPtKg9CxacZPdNulCIG8A1HETTx
 bSf8A7eZQvnJV9rCJ1uVEbeJt0Qn2l0=
X-Proofpoint-GUID: 2baCHtVQqRguhm1kuSowt8vkfAhZyR3s
X-Proofpoint-ORIG-GUID: 2baCHtVQqRguhm1kuSowt8vkfAhZyR3s
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 malwarescore=0 adultscore=0 bulkscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300033
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30-11-2026 10:22, Shawn Guo wrote:
> A buffer allocated with FASTRPC_IOCTL_ALLOC_DMA_BUFF is exported as a
> dma-buf that can outlive the fastrpc file it was allocated from, but
> it holds no reference on that file's fastrpc_user. The dma-buf
> release, attach and mmap ops nevertheless dereference buf->fl->cctx
> to strip the SID bits from the DSP address. If the fastrpc fd is
> closed first, e.g. when the remoteproc is stopped, the dma-buf release
> reads freed memory:
> 
>   Unable to handle kernel NULL pointer dereference at virtual address 00000000000005e9
>   ...
>   Workqueue: events delayed_fput
>   pc : fastrpc_release+0x34/0x70 [fastrpc]
>   lr : dma_buf_release+0x40/0xa0
>   Call trace:
>    fastrpc_release+0x34/0x70 [fastrpc] (P)
>    dma_buf_release+0x40/0xa0
>    dentry_kill+0xec/0x2d4
>    finish_dput+0x1c/0x90
>    dput+0x3c/0x40
>    __fput+0x110/0x2f0
>    delayed_fput+0x4c/0x68
> 
> Taking a reference on fastrpc_user from the dma-buf would create a
> cycle, as fl->maps can hold the same dma-buf and is only released when
> fastrpc_user is freed. Instead, save the handle returned by
> dma_alloc_coherent() in the buffer and use it in the DMA API calls, so
> that the dma-buf ops no longer need fastrpc_user. Remove
> fastrpc_ipa_to_dma_addr(), which has no users left.
> 
> The crash was seen once on Nord Ride when stopping the ADSP remoteproc,
> among many test cycles. Whether it happens depends on the dma-buf being
> released after the fastrpc fd and on the freed fastrpc_user having been
> reused.
> 
> Fixes: 1d94ce8996d7 ("misc: fastrpc: Add support for new DSP IOVA formatting")
> Cc: stable@vger.kernel.org # v7.0+
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---
>  drivers/misc/fastrpc.c | 21 +++++++--------------
>  1 file changed, 7 insertions(+), 14 deletions(-)
> 
> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index be183e55faa1..67a16b2368ba 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c
> @@ -230,6 +230,8 @@ struct fastrpc_buf {
>  	struct device *dev;
>  	void *virt;
>  	dma_addr_t dma_addr;
> +	/* Handle from dma_alloc_coherent(), without the SID bits */
> +	dma_addr_t dma_handle;
Nit: can you add comment for dma_addr also? Something like:
/* DSP-visible IOVA, may include SID bits */

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

>  	u64 size;
>  	/* Lock for dma buf attachments */
>  	struct mutex lock;
> @@ -371,14 +373,6 @@ struct fastrpc_user {
>  	struct kref refcount;
>  };
>  
> -/* Extract SMMU PA from consolidated IOVA */
> -static inline dma_addr_t fastrpc_ipa_to_dma_addr(struct fastrpc_channel_ctx *cctx, dma_addr_t iova)
> -{
> -	if (!cctx->soc_data->sid_pos)
> -		return 0;
> -	return iova & GENMASK_ULL(cctx->soc_data->sid_pos - 1, 0);
> -}
> -
>  /*
>   * Prepare the consolidated iova to send to DSP by prepending the SID
>   * to smmu PA at the appropriate position
> @@ -482,8 +476,7 @@ static void fastrpc_buf_free(struct fastrpc_buf *buf)
>  	if (!buf)
>  		return;
>  
> -	dma_free_coherent(buf->dev, buf->size, buf->virt,
> -			  fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr));
> +	dma_free_coherent(buf->dev, buf->size, buf->virt, buf->dma_handle);
>  	kfree(buf);
>  }
>  
> @@ -515,6 +508,7 @@ static int __fastrpc_buf_alloc(struct fastrpc_user *fl, struct device *dev,
>  		return -ENOMEM;
>  	}
>  
> +	buf->dma_handle = buf->dma_addr;
>  	*obuf = buf;
>  
>  	return 0;
> @@ -896,8 +890,7 @@ static int fastrpc_dma_buf_attach(struct dma_buf *dmabuf,
>  		return -ENOMEM;
>  
>  	ret = dma_get_sgtable(buffer->dev, &a->sgt, buffer->virt,
> -			      fastrpc_ipa_to_dma_addr(buffer->fl->cctx, buffer->dma_addr),
> -			      buffer->size);
> +			      buffer->dma_handle, buffer->size);
>  	if (ret < 0) {
>  		dev_err(buffer->dev, "failed to get scatterlist from DMA API\n");
>  		kfree(a);
> @@ -945,8 +938,8 @@ static int fastrpc_mmap(struct dma_buf *dmabuf,
>  
>  	dma_resv_assert_held(dmabuf->resv);
>  
> -	return dma_mmap_coherent(buf->dev, vma, buf->virt,
> -				 fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr), size);
> +	return dma_mmap_coherent(buf->dev, vma, buf->virt, buf->dma_handle,
> +				 size);
>  }
>  
>  static const struct dma_buf_ops fastrpc_dma_buf_ops = {

