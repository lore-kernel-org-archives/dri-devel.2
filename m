Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F9BD606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 00:33:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a+FVYvQw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZAUMOKQc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4ADEC10E2C5;
	Sun, 27 Dec 2026 00:33:31 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8033610E2C5
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 00:33:19 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BQKfhYa4115582
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 00:33:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=TUrW8oLTW82P9moi8g3yAAGk
 VDIAEY05x0mo+SsFZO0=; b=a+FVYvQw2cj0qYw1s/YTtg9JR6oSwLbc+sDYgweQ
 qobzfH92A7Nty7NN8eQRJSF6bP+gU5vzY9YZ9wtwh3eB6JSQdJAkBMkr8zKHMTk6
 BCm83JbGPuHEufGkxZCeLevwSql57l66kF3XiQ+xlPaZWkN61tFR8RyNbIcbGrax
 1ym7ekMpLXwKYS9io6+RtLsLtSUJlwx+eRr/yMd1d0HsanaK5WzYNT2XEqDsTV6n
 FfJHlzFJNX1UlCdmTdkzVZB/wriinLRMnPjHCOB8FAhVOc3zxrjtIAw5+hJfSaDW
 Bd1V2Bgd/Gt1xLc+DZAuqBpzixlRvp6fIoABxJrD2A7ysQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt55yhn0j-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 00:33:18 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-93cb7f9bb86so882618385a.2
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 16:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798331597; x=1798936397;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=TUrW8oLTW82P9moi8g3yAAGkVDIAEY05x0mo+SsFZO0=;
 b=ZAUMOKQcTQ18/cM9AMwrkzRfsSMjyMoiok7ZbS5v6lCDe1Uvo3dYrAohs3we/60zzs
 KWtTJkUIOAfNrMVrE1T1X86PQKaTiuLN8YVV4HuMSKvt6VGfjfRMYuZtr//eQHuXvu8C
 FHg0ZKpMiOEfTsuM3pKzNNea0GbM4t30LlFWH8QJCTpRQUlhRubs7sbx342PzsDbKkhO
 8eyCbTA+dFZINNetOedW4HIohPQasn1wiIAwm3HKEMZBdOyeGmpTm8X1nKpK7BD0HQql
 y+7ax/qjXFbAzx4Vt/xVF18mdB9Nn71Ueo2Givp5FkJSjuv0RqZuxgGbZRV+vfB1IL4v
 9Apw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798331597; x=1798936397;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TUrW8oLTW82P9moi8g3yAAGkVDIAEY05x0mo+SsFZO0=;
 b=iQwbmdFtNU0fm22xwoFXh1vfXdceKa9p5iljl4+jsPvzTo1695LYYAydUYIsN3/Xrb
 GYN6AF5Qt0AguaAiqAHcxgQUG3HPcWqZ21ItxQW5jgnD6Zm/Ush/iUM4iI2V1KLDbC4y
 VAwLRhI3kUfexX8bA7/G5KQrQIeb2NPpqw5FFCtm/R3fT4WwZGsT4IQu6BCNOPl9TUtP
 c7zRsHynk7vk+VPYk/rt5XkDnxlKSVMZnE2DTEquTzEIAGZCmOpqzCsNUCyF6vesdyEo
 IP99EAsPGrmFPc+8lZyA/rXC3mCwZFhOl7jiROY9TZBXjIwtTTkgcyZXvhtJcrdSzOMa
 zV+g==
X-Forwarded-Encrypted: i=1;
 AL+hErG/wb8UZl1Hjhlp4AAYfFGVBvkKhUWpPBjXRyvEx0yjSXAs5Z67MMU0uAZh7uEKqrwgB2vqPqn6rPk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEODbrKlRxG/If04Y1nfQvEitT/xVwC4kKP+x1sxqkE+wRiJx/g
 HPTtREtamD3gSeR4FAw0Fh1y0RN34FlSF3UiyN2wxXmaN9ZwVgnkTFwBh5weeSaifV1hInJiqUq
 vgMQ6r/RJtHJ1Q/ndEV4vHw3bSrAuii3xzy9W7G+Y2YoD2iVBbXkJha23kMVRrE+VstIVfwk=
X-Gm-Gg: AZFdTZcomV53KrtoDNIzWobAxOOTPrjKfptoUhtvud37lQpVrP1BrlVDK/SdGMohbi/
 YrEx1CEtlLHdygl6ybJBZEShUkA3c8p7Q1cTzW4cFDWTfmLuTnEp3TcoiZedkf+DDEaG7auoODK
 7q7ojO07GHqBi3b6YL14R982S5OnSqT9nkbzjuutifAHRbVavkD1saBqEoKUYV6DQWLPKxIDyWu
 N4Pno5Hk/CHUqHwp+5LjoQy/dwRcFAZ/UkRhihp7ckIp/F++1Ml4NIHN3paM8LSI4lCvEPBlLrz
 C316Qip+uFIphLyaLw1fxeFqqB6M34RG6sf/OuL5Dv/z5DDR6HIi4IHSmNzTmMa7Tw66IZawgpp
 EqVKCMjg/ooZLhkMyuFmcwaHYM74eCVWNhrBqYE2Gsk+z4m93tUZa7y+ygqIhbARNbyxJENWYeg
 nMmYhjQ1MVxNpx9o4NaUKXmMPGb67Q9M7Q9FmYy20VinzyKpsaYKshZXlCvcCc95aegBu23SSf
X-Received: by 2002:a05:620a:258b:b0:954:9838:2264 with SMTP id
 af79cd13be357-9562b26849fmr3042173685a.13.1798331597342; 
 Sat, 26 Dec 2026 16:33:17 -0800 (PST)
X-Received: by 2002:a05:620a:258b:b0:954:9838:2264 with SMTP id
 af79cd13be357-9562b26849fmr3042170585a.13.1798331596861; 
 Sat, 26 Dec 2026 16:33:16 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e8d6842sm4364571e87.6.2026.12.26.16.33.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 16:33:15 -0800 (PST)
Date: Sun, 27 Dec 2026 02:33:13 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
 =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>,
 Andrey Derkach <gabin278@gmail.com>, Gray David <3059305632@qq.com>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] misc: fastrpc: fix use-after-free of fastrpc_user
 in dma-buf ops
Message-ID: <x4rwohrpplgly7gdyin3excdjszfq33omecq6flzhfftqi7flz@5inlze6on7wp>
References: <20261213144138.99522-1-shengchao.guo@oss.qualcomm.com>
 <20261213144138.99522-2-shengchao.guo@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213144138.99522-2-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAwMSBTYWx0ZWRfX1uXUi8Iv7fnZ
 COabGUJYwR1/3trDZd08zZrKdVOgWi/uVcEVULXgJiTDSG1j8l5HujlIg40ROBPrVS9oEm7AR5b
 oygd7BcGB3PuTmxwGEUbLW4syZS+7Y8=
X-Proofpoint-ORIG-GUID: MGxANRltb3ut8E1T6GaZjP37t807UXQe
X-Proofpoint-GUID: MGxANRltb3ut8E1T6GaZjP37t807UXQe
X-Authority-Analysis: v=2.4 cv=c/Q+0h9l c=1 sm=1 tr=0 ts=6b305cce cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=WpZiZIXuInD2bgGw8VAA:9 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAwMSBTYWx0ZWRfXwcS5F7SPiaoM
 izd7q++YMnU6KBycbokt9TU0ser9pdu6r9LqkbznWN76+Z1g28IAE7+FUsHGxgfyC+xECzB0rtD
 tgk/8Db4ORC4q5gKPckjefpTw2Oqrpk+zYZ6z3oP8UrDBlvhZv78BQxRzLTj2FcExWpFeGMg32T
 vWnnC51LwY9jztY96RE9KCwhNi3J7QIFFdoFetCQ7Oi6vLMaErEp8cGfBdtaLKmHJr5CkfD44D7
 38y7p+mxXl/TiXiIkHJBOtyM6Xfg43ezzSIyel20pjf20G3aSjmXSPVyWtiAD3BsTfDLgt5GkOZ
 ePrO+dUFfpV5TubYHN16W2LpaRrcTVa2INR1TShTabZuR18N/RYZXT5qX9zc30BNhMj7FWGbT3U
 9mtz/18Ckm8wK5S5DY+D4AzxgLRT1wmAjePHk29orjFdEQyB47jOPxNjOgeM3+coPQzirRAgMx8
 i6WrO9m77CN8vKDToRg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 clxscore=1015 impostorscore=0
 spamscore=0 phishscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270001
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 10:41:37PM +0800, Shawn Guo wrote:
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

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Tested-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com> # SM8150 HDK
-- 
With best wishes
Dmitry
