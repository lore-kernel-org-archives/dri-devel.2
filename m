Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E90B606A329
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 09:30:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XDHXuHwL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JqHiDf3S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8BACA112E7D;
	Thu, 17 Dec 2026 09:30:44 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1AC03112E81
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 09:30:33 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BH7beOH2773770
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 09:30:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 /hXr3VsdhjsrA8HXp6DdNcIqFk38ZuUShzIyDKezxq4=; b=XDHXuHwLG5aGzQUa
 t+eWxnExcybPmI17diaumQKPzWeuoK0NPpSpBACg/3iRIzLC1GdbK+V2fnHMk1n0
 8MaG8ZwVS00pJCoNzcUYNKHjoLzDYBNhI3i6ljJvok/CpVspQbLcvQ2tn9KGqPBg
 g7k31KFtNjgtumbguz5CVbiDx+/ij037hlrXt65wmalV99Eo2LHS+P43T4wh3JB7
 IJM5PzFFS41AIsJG9iW2qjVfWfvGjZByabMps+aFLIQAXhNers69NJwE1S9t7fj4
 jYdFnMRMAmltj+cA527d0TawRzTSww4S9K6gZMGnzlDFczqOP8BKCLN+kr1DHgHM
 dJbPiA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com
 [209.85.210.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yghdw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 09:30:32 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id
 d2e1a72fcca58-8b5e3b5daffso677115b3a.2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 01:30:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797499832; x=1798104632;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=/hXr3VsdhjsrA8HXp6DdNcIqFk38ZuUShzIyDKezxq4=;
 b=JqHiDf3Sn1UNSuS88FfS2Qd7jsFrpWKT781812Ey5e7TqV0YyiUp7h9nKroy7uY3fJ
 idHQkdQKmLHKvjbUuHhtYkQ94LIY3FqxGjELnptRijWXMT7mUTJlJEoF66qNo7619sgI
 sgVpx9cNWfqxEf4ma9rmA0kErKTrFI5Ozurys0UVZH2Eo4ACFB2rZwg2igDb3roFACS7
 A8PD/+zcWTux2Z7GoinBOoXsg/IN6oVNVGoiEegyyakDwHddQGfvW+6aUZsHeh1pHY85
 RaFHEhiy8ufTLeEi5y47QZ8LO7EFeL9NHe1YUbnnlYco28UfDHmyKUNghgfPTD/5QSvy
 1MWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797499832; x=1798104632;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/hXr3VsdhjsrA8HXp6DdNcIqFk38ZuUShzIyDKezxq4=;
 b=sgieFZs6N87DUNg5pM5gXuDXE7vxodGjMD9sPN9zaqfSgX0uvY3AcdFvf6beNSKGmX
 k3Yjqsbupa2rFxcqVm7JwKqGeCIie51JgK/yv/Ys8dBso72QxHp3zJTTExJzlL7H8XWS
 rKABoJhuBFCyL1ZLWKoL7oyQLX3PBCRHLaqmJ+T+PSuYPUhbE5GohiAFgofFPdblmfkX
 FQkqx+6fP78Sac+lbnJ9zdhqOuqfqtYd4apUG9iFC9N++eNq3FCVdZ4tpLEm4m135pAo
 wBFaJjSltGZaEOSw5l7vlCd4DsFr2Cy1gVtK2Cw71F+uaLa4B+imUjUkfwn+icEolJur
 ZMWw==
X-Forwarded-Encrypted: i=1;
 AL+hErED3g9w/RCuKtXHxGD7KREIYQBE5j2jSLPgB0rXPVezecRfBRePS/FT6Htn38pVIDQGqBK7LI7h6W8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE6SAlw/ldZsNogMUB9L4Eg2JcxinU5fwAhCLacgYNvf9PktGVN
 MqTPPEOIbSmqt+ZQoIlmyEzjipvl3HBQpuM5EGwLgNUEc/4uMe7818ajWv4Kb/I7MgO9xI3/VKX
 hhz2c7qP+dv0dCaQwxVdOnJoa5ApdIHFsBdvH9GmrgJfgszwk5Ls9OznlZq8FshqpL2Dd9LY=
X-Gm-Gg: AZFdTZfCOO4kQigq9EVzPnWJrcXWxAQV8tA1eYct/aNEvSCiACDx284+LTg707AAEfX
 y6xWtLFrRl3QJXBWN9QrneyWrDWOwHtLESnTVFaZKGcFT7u5GHmXumdXJsWmS2IjEpvbbIhaIh9
 SXD+/8gu42+YlDmIxhVnH81xynTXLqkulO/Rkjwu6jRKEFtQLtZiOWXgS6eOpYA8EW7nwlxaNbA
 8MinG/aEGsiPSbd1BhQvZ9ay68lSqBSwsm6XV9saOzyMwjK5MC4uXm7dv2BNGGoVkN9s5rEBueD
 x1uTW3HcKDyDDYPTsXM1qdILfmjlGSaxjUfedPkTP+8+8UyiksJeqHXv8P7/BC9YBQptFB1Uxcc
 Ie70h9XlRiTFbqKsn3bM2TrxtC1LZoRajz2DUkzpcvHXG+WlKua8LNxq8TljssZs5zxCl3C7LLh
 jx7YG1bfGW+4SH
X-Received: by 2002:a17:90b:3986:b0:3b0:968f:fdef with SMTP id
 98e67ed59e1d1-3b97029eb05mr1178899a91.49.1797499831767; 
 Thu, 17 Dec 2026 01:30:31 -0800 (PST)
X-Received: by 2002:a17:90b:3986:b0:3b0:968f:fdef with SMTP id
 98e67ed59e1d1-3b97029eb05mr1178858a91.49.1797499831210; 
 Thu, 17 Dec 2026 01:30:31 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b945e30ebcsm5890099a91.1.2026.12.17.01.30.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 01:30:30 -0800 (PST)
Message-ID: <1071b72e-754c-4dfc-b929-4cce6e283e0d@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:00:27 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] misc: fastrpc: fix map leak when copying the MEM_MAP
 result fails
To: Yige Jiang <yigejiang86@gmail.com>, Srinivas Kandagatla <srini@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 Xuanzhe Yu <xuanzheyu6@gmail.com>, stable@vger.kernel.org
References: <20261208051052.18332-1-yigejiang86@gmail.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261208051052.18332-1-yigejiang86@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23abb8 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=QvF23oJP25ZzjxJO330A:9
 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfXwxGCJBCV7vk5
 mG8+/XjRlBJYCLvJwf4jwZWpZxx4IDpdrwXDznis+B6G5ggb7c1YH8xhxy+jVuUW0LUIF9iyMM9
 DM5j8XyQPKnAnbWiVK8OKeGLvFPJ0C8=
X-Proofpoint-ORIG-GUID: lyBCuSCBhK2YKN8hLAERmDVb1b1CwrMJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX2GOSq+Fr3tq1
 q2J2JmFAf2QAD0fG3LtuAXkO+HUaZx2MLIWXySaHgQeA0nh4uyrxkPiK43wtI9TzbcTqFoeVE+a
 OCLMEaXo2zhS1sHxAmbFwJV0se20kPW0feTi/3071mAzI1kqHqsZQywY+3/Ss4uRInZxpN1lt0B
 M5h4CIjngkjlG7GoFArhOH9tooYYxjzY12xNm+JMeJDiPF0rm9bmdWfge9vIKb4rFgFR/EXEBnc
 9a4b3DjQXD0rM/Yd9ENKCChM7WMhvL8+gBgAgj8w7+kHtwXTpvD4pOmLDjs3RKnhyzAnFO3Pyey
 Rg5Jq3MmZP+CkfXtjvfFYl7CcA80GMv212hwW6wD1M86uWYm9DLuQyQhZMzNv6oAvTmxo/e/cnL
 sLKjcioa1gvkK8lEpIRn4CghSCgF0DVWJ2yWgOtAtKFk3z/IR7tgCjvU4oVcNZxOWKpruIM41hA
 n7fR9Fak/v7EmsVrQuA==
X-Proofpoint-GUID: lyBCuSCBhK2YKN8hLAERmDVb1b1CwrMJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170037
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08-12-2026 10:40, Yige Jiang wrote:
> When copy_to_user() fails at the end of fastrpc_req_mem_map(), the
> mapping just created on the DSP is meant to be undone with
> fastrpc_req_mem_unmap_impl(). req_unmap is zero-initialised and only its
> vaddr and length are filled in, but fastrpc_req_mem_unmap_impl() looks
> the map up by fd and remote address, so it searches for fd 0, logs "map
> not in list" and returns. The DSP mapping is left in place, and the
> fastrpc_map, with its dma-buf reference, stays on the list until the
> device file is closed.
> 
> Set req_unmap.fd to the fd of the mapping being undone.
> 
> This was found by an LLM-assisted static analysis tool under
> development. It was not reproduced, as no hardware with a FastRPC DSP
> was available; the change was only compile-tested.
> 
> Fixes: 5c1b97c7d7b7 ("misc: fastrpc: add support for FASTRPC_IOCTL_MEM_MAP/UNMAP")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
