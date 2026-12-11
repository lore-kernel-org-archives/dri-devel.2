Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11243606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IhhEWqRU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NZup4YSU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 749EF10EE2B;
	Fri, 11 Dec 2026 17:00:20 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7576F11353C
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 17:00:09 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBGuVfn297994
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 17:00:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 cckA7TAIyyGRay4nMsMG2L16oyV4BkAydB9AfZwfBW8=; b=IhhEWqRUWZKXp9Ax
 tfWggr6/ftjEI9F8S68zp8NtOFxrDoV1lqDervXgOD0aQvI1WH6FtGMh1QfHD0Co
 ubS1RXUdVX1ZX6ZIjlQ7Te9pYJh5f/D4o+/C3J0HOhA4Rf8JfAzRwWsLdm656RiD
 y3Ztt32kQoemYPa+EnWWObY2kjEf8ZG+B6ICcLrx3KORd4gNuzegQpHhvtV7ZHXc
 3Lr64+azbTvhCCPmiLuDzg9LR+iN3z0l03ts7iniupuUmcPChKbj/PDE/wqFnSlS
 2xbdWA6KtyhnA7TwUBPWKqfX9qFlHZlFIW123QDD0Ja0g6hb0i7AnZMHV0QkrZeM
 0B8cFQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbbk2q-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 17:00:08 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-386c3309469so1681962eec.0
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:00:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797008408; x=1797613208;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=cckA7TAIyyGRay4nMsMG2L16oyV4BkAydB9AfZwfBW8=;
 b=NZup4YSUuOgZU9vHO3xDr5im39twzD9LTtAKDzO2YiZ0XVIQteZoeO+8RpyqOVjmSp
 0DxybAg4p5ZErSDd3Kvn3sfHRM/EKG11xPJD6O84cxTZbhEIKxxh56iqXTY3EmPiFFop
 FYO+pgTlkj5DOUcbgNt5luEnoir8W3zDJF4TvP25npA4+mJMsbb4sW8SNxTiFYXswyQA
 3K4URBl4QNA/owlklgPse5K743jHIeHO3yO9rfvJHk1d78YftNROm0+n0RTbU8ccaxk+
 q7Llqg8nlOm4xIhlte9LAoLoeJlmTjPdmwzaY0UyGfWI1oNdUQ8oKhJWWTF8enjHbgT8
 ejfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797008408; x=1797613208;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cckA7TAIyyGRay4nMsMG2L16oyV4BkAydB9AfZwfBW8=;
 b=vNj0i/RuLT9ynPMZg0/AZsXzBW3sIO2eGWoGTyYV73rqiSyZvK9yiQHzjwtlza2jMG
 Ahab31e71V23xvbsmExiWgmqIeLnRr7pqd9KMuf8JDdxg0XnJiD1zg6jsS44ZokCVoVy
 U+9YKqX9f23+3yQkp6/66KuMnrCXX0pvBbqqo2oSLe6/HSgT3AK8LQDNIBb9L0P8VpcQ
 ZO7SOffe42ocMu7uxmO2NpLXa2G7/YrfChyFJE+MooM+Fdr4IB+v3v6poNaOTOTrNyD5
 7uFfKVjU35B975RsEG0t+f29tzSea4SEHpp0ViiB4Ij2ZIf+/8aVxW2fZRTINAkaVd4E
 C4ig==
X-Forwarded-Encrypted: i=1;
 AL+hErFdEWK7gtfvDsG3CAu/GDA5tLe0FGkfwvh5e8oqkO8Br45e5vfuS549Tttn8yaW+TwrY1vV7VmNVAs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHJyUG6sAnsg0jG0IBDLmPfSXVqa3nz1MrFmdubH0SBNL3kqed0
 RrdL9MMmGspdcvkWQRq60dug1U7XHI1sdV6flYqbdoQEhk8YCxmKyd0PyZ7wImViqQeAVwcrslk
 QZpl4FYn7k1xLHO0rLV5NQ+IivGLgS04nxO5Y+cHE+E4PX75J2QN6dVVu10ujn0BKJePzVOU=
X-Gm-Gg: AZFdTZfyWyEuNQbCEalZmAJA4nN4OcC1rYIldUGLulwIfkf/P6LnJhtKB9U8Qq9zml7
 +cYkVs0rusd0WAbawGqKeDm0s5gw78em55oO5d5Z9CurWlrR9QMT56Es8w0npogLBcPpMAsQmjJ
 aP1WrBAd5iTL3vykjcqHJbMGaFiBO44q+DZyggowJYD1ss6hzYgxxxxsr97reSDbWUo54bnNsXS
 6fqDadBQ0Y5eTvUD0cb/bVkG/73ZMIDGfKazwFXP6n8+6d3Zixcud5/mwK6tpS0zY/I9DvX/WHu
 Mzgv0npQWU9fzU4/U0JhawPM3WSBENmBkfPiuH4LQGEBMcOi8MtBp03rF14WSrJ2x3kKgcA4Nq3
 dQEAUzvcbPuQMnFDrNGVpcY+/54fNuhZcNEwffPzjT7hTTEGyaECtOmp5dakQQ8s7u79I1cnCzN
 71zPj/PCTkA2FFK34frm918ak=
X-Received: by 2002:a05:7300:6d22:b0:37b:e01b:9f15 with SMTP id
 5a478bee46e88-389e3605fe8mr3177481eec.24.1797008407695; 
 Fri, 11 Dec 2026 09:00:07 -0800 (PST)
X-Received: by 2002:a05:7300:6d22:b0:37b:e01b:9f15 with SMTP id
 5a478bee46e88-389e3605fe8mr3177417eec.24.1797008406742; 
 Fri, 11 Dec 2026 09:00:06 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389e77968e2sm7694009eec.16.2026.12.11.09.00.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 09:00:06 -0800 (PST)
Message-ID: <9857e4b0-935f-4f47-8097-03b73c0a2ed3@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:00:05 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] accel/qaic: Synchronize access to dbc->bo_lists
To: Bilal Hashim <AeeSec@126.com>,
 Carl Vanderlip <carl.vanderlip@oss.qualcomm.com>,
 Oded Gabbay <ogabbay@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261129065740.864-1-AeeSec@126.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261129065740.864-1-AeeSec@126.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: q5FvPJFzHnv9ENmIZ7FoahNhCOu7a1sq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2NyBTYWx0ZWRfXyKj1tveltRA0
 i7tGBGbCJYmXWEgBseUa8AM1NMq0NXcZ52ns84wTlpbRQpFOCxs/Ec6yzTyq3O8+b5WoBbtEX6Y
 sHHGF/OkS1FTg75BRsk7URW7xUEXgORiX1ahnV14N9yzp7gQv5Whgp+qHMfrzC4d7R1TFZXv9h0
 A3D0xah53vIukYR4jeSATccydOWQ3VxGxFPNYW8mR4B61qOibvPxgXv1okQ57Apdq3DerMDYlk/
 mzdPGoZOD4/UZh9Dt1KQtm1yjDeIqxUJjljAA52vlB9P/OOXWJXL8JjuC6HKYRbMtL8FkcG77fM
 8Xy6nLr54gOKjJCsBepIn7KTGgNfSCv/ZGfKvMe4DHQ40bdFdckvvo85wY3EH3f1p+L026QHQb3
 Shs1y3tv9mhMXFAsJkn49hBLfJp4Ijm+L6uwmDV1g6EFcNfmQoF4Kzrkbs0is1pS+FqlTsWrATp
 7ERHuPcHvsM4+Oo1xxg==
X-Proofpoint-GUID: q5FvPJFzHnv9ENmIZ7FoahNhCOu7a1sq
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1c2c18 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=gnbuhwpKAAAA:8 a=4O3EUyK0OcZbYpYB6GsA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=HL_VsaX-4L8esMsM0cMV:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2NyBTYWx0ZWRfXwBa+1qmCZY0x
 W/qUErYBTU0c8e4RMr/0P7al9vyu76/QNWaZKo1iEPHL8hmq5YyaI+I2R+4v1+flLWN+pibAG0y
 PbfTFiYtlS+SP1ziAz1DKZhGzX7oeDw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110067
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

On 11/28/2026 11:57 PM, Bilal Hashim wrote:
> Each `struct dma_bridge_chan` maintains a `bo_lists` linked list of all
> sliced BOs attached to that DBC, which is modified in
> `qaic_attach_slice_bo_ioctl()` via `list_add_tail()` and in
> `detach_slice_bo()` (called from `qaic_detach_slice_bo_ioctl()` and
> `release_dbc()`) via `list_del()`.
> 
> However, `dbc->bo_lists` is not protected by any lock. Both
> `qaic_attach_slice_bo_ioctl()` and `qaic_detach_slice_bo_ioctl()` only
> hold the per-BO `bo->lock` mutex and shared SRCU read locks
> (`usr->qddev_lock`, `qdev->dev_lock`, and `dbc->ch_lock`). Two threads
> from the same user concurrently attaching or detaching different BOs on
> the same DBC can race on `dbc->bo_lists`, causing linked-list corruption
> and potential use-after-free when `release_dbc()` later iterates
> `dbc->bo_lists`.
> 
> Add a dedicated `spinlock_t bo_lists_lock` to `struct dma_bridge_chan`,
> initialize it in `create_qdev()`, and hold it around `list_add_tail()`
> in `qaic_attach_slice_bo_ioctl()` and `list_del()` in
> `detach_slice_bo()`.
> 
> Found by manual code inspection.
> 
> Signed-off-by: Bilal Hashim <AeeSec@126.com>
I acknowledge the issue you are pointing out is valid from a code 
inspection.  However, I do not think this patch is a good solution for 
it, and therefore I am reluctant to do a quick fix unless you have 
evidence of this issue being triggered in an actual real world scenario.

My preferred solution would be to have a singular dbc lock for all 
operations that modify a dbc instance.  That minimizes the number of 
locks in the driver, which lowers complexity and reduces the chances of 
lock ordering issues which has been a historical problem in the driver. 
Attach/detach is not considered to be a "hotpath" of the driver, and 
therefore an operation specific lock for performance does not appear 
justified.

I know someone working on this issue, therefore I do not feel that the 
issue is ignored and I would really like to have a proper solution.

In conclusion, as things stand, I do not plan to apply this patch but I 
do appreciate your efforts to look at the code, find an issue, develop a 
potential solution, and propose it.

-Jeff
