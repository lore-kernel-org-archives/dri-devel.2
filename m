Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 549B5606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 10:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UbYuKM/M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U4Xr6I/9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC03210E5AF;
	Wed,  9 Dec 2026 10:39:30 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 35BA510E5AF
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 10:39:20 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9ASJR02324518
 for <dri-devel@lists.freedesktop.org>; Wed, 9 Dec 2026 10:39:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 qEVyzaLmtFXq1vAC9zsH70QvHWl1R/EUKa1imniSmMs=; b=UbYuKM/MfgFqrvkY
 UN8q3VYF9YGdN9ZyEiNFNqJ2+E4jKLcpLFyGKCq7INCg4s3kiXfZpcS4J5RFKpr4
 o0a+YuASoUGtpHWKSrx2eetOlcYcTIElSwwRGvzeGmfjqba2KcINwIuw+7Qka98f
 VPiq9gVUZe/VSdTUA1gzthZ3+mn5H8+UpSZo0sis7AW5vvV49UNyC7zGTbgooEsA
 JeZMZu8oQq7nBm+tyVZmgNWt9bJGhwskw1pVjy24U7ahx6qn5X+m+KisyM0Nci7Q
 TEgQtwE4jB14gzpREqSRw2QK+eKhKwv5ZWQnL+d88dBnrUzwV0u9RFrmfdGgxyWz
 heb2zA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amgunk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 10:39:19 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-94964828890so14885385a.3
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 02:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796812759; x=1797417559;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=qEVyzaLmtFXq1vAC9zsH70QvHWl1R/EUKa1imniSmMs=;
 b=U4Xr6I/9bGCeyJzP1jUqUXV+Vv+SG0JzercPI6hC3eA2DdHQCJweKmybdBYar+fwh2
 iCCrW9jT5o/HoUMYQ05uTHXmrm9549fxkF/G8lmXQoTqrixw3A6lqLcCRRxxEENSsAcg
 5CT0ArW0rRF/K/XVTkrW57oT0IQ133tHPmu7qGPA2ryb2Qgrq2S7bNn7ZKIh/DmPqAzP
 DGIV7YWSlfE9rQSEK5mdSE2n/Ds+oYgnuqp9DAMsiPn60YruLwcpEbhL8lcHpoTutCwy
 tLkxzgXwpxmTxxgiRw+4rnd1Awz3Nv2dfhKcaRry1mtMMo+0a15L99ZNwPDfPItYt7II
 nVUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796812759; x=1797417559;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qEVyzaLmtFXq1vAC9zsH70QvHWl1R/EUKa1imniSmMs=;
 b=wvUY8isB2OayZjecl5267vA7xjhrf+/BFJcowm+g0Ts3zX2miSnfXeXW2FmS6HbTrD
 6VK8VVdG+eNm8lvtUmSAEDK1v2nM2LdLGPZEKyQzfmpT8BHMXnJ4B0owGaGTW/D7PWrs
 a71TaqUGQvrgKipq66FdPVsfuvTZursbu6MyX3el1BXPoUwo8hSNyOSctu4zI2PzGZp8
 EAMUZkhPIxSXG9gqe5Q+V4hIdPf9sHmUlhTZVZob4KscHIrDC5yfkwxPDoDBv5IXLElg
 +ORCmIlMb7TaDfpOIDsMmv6P9mFMuN14iY/yRGxJ+b1EOiWkAmgZfdG+jdt+ljf3DpW4
 yWYA==
X-Forwarded-Encrypted: i=1;
 AL+hErFIJTroph6deH27JVRIYtHN2EqPyixcCRbUxBAzi+XBb7ZJ2Q5RACYFurig775Nek6UC+ANr+CF2ac=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+Rat7N3iSwG5+IfL52aKjSLPKdDSIpF6IBI4zJeEQulkqriZgf
 IWgSXSlcn6TtxrZgCw1iPHaja3rtEPg9ckfr8+BY8Qp5tNOi/3Gx+tXf/sOR8JNfbGVYqJd72mB
 vLqrrbQt2DU/ncFpJ9eJ5lLU3oMJ7eJPzovWOpxBbITRPKTejT1nGm8DWyKiyLLWIkIHByjU=
X-Gm-Gg: AZFdTZeoYx+AuIPazcNnhcsVSikRyGoscFuhUYdFCo3TO31Lq/PtzVevCbSfSlQP4X0
 jUvHKlqMWF9fEPgsg1D/Vx4nbIpXC8mvmqy85yEjLtSSaan+j0u5DvRo2mjxHM8ocZxmHSnLe6K
 QIyrC/pSylwChIJ1AH3lZwhmMwpk4DNmgUyQ+uITxxJyf6BPhVnuIoKJGJd47IDexpFs7HNlE8S
 mYRMWkKXJD+hoOKbIo1V1uKb8bGtGK8feWqfIXv/CNSnaKU8VjXk//Ypr+Ohxrsfgo2NgXW6bIF
 PPOD/b9RCHIPPFnBFmjYf1QItFzl7vKiWhmZCwbmqahWQiXwfIHXmzEiJpVAG4Hi+eXR8WBT2aG
 PsdvVSboHH3B8HnKvHphLmVmpWNRurLeQfuJxeK7I10XEFQRHMoNRJF72bomCESCp7TH5ow==
X-Received: by 2002:a05:620a:8b04:b0:949:821d:98 with SMTP id
 af79cd13be357-94ac9481d78mr128996185a.4.1796812758683; 
 Wed, 09 Dec 2026 02:39:18 -0800 (PST)
X-Received: by 2002:a05:620a:8b04:b0:949:821d:98 with SMTP id
 af79cd13be357-94ac9481d78mr128992985a.4.1796812758222; 
 Wed, 09 Dec 2026 02:39:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6be66671583sm570189a12.32.2026.12.09.02.39.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 02:39:16 -0800 (PST)
Message-ID: <189b1f6b-f07b-4abb-bdcc-7f071b88e017@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:39:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 00/31] drm/msm/dp: Add MST support for MSM chipsets
To: Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Joonhoe Kim <26rote@gmail.com>, stable@vger.kernel.org,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Abhinav Kumar <quic_abhinavk@quicinc.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: wZsfedlzdtZfnYUaz6gKYDaSKabdQRYI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfX1Nf4rny1sqH/
 HIy2Ms8P2tiVJbI84wU+UxoTF40Nq5ovJb+ER0hnCczLTCwR5oYOXB2ina2n7Amo4KeplCny/z1
 bqbrVdelYBAtnvC9TjDnBHPjTWuVhD7Lfo9HXOA/TpjRmtGLrvOVwcw+J0E/l3TtR0KY+BrPEQq
 fadpRMSWsNFcEBdi0J0lFq4dNv3QmsJDIy7JYhoAj5lHxUzrQWXFmHpATqbdNB7us00jpJ+rJiJ
 TYrwGF53tWvMjSvh6J1g0nt/uXwT8OHp2h4Yg655PQZyInqW+06hi22revH4JausbDaeOX85rTn
 L65B9NnkV9yOkT4ZfwfkPAIXxLNq6qlfVnibfzFe1AhrCY0LmNbWT1m59kltwI2fI6z+JsEwQNk
 7dctSEkN46/5g42o5l/2XOIMToBaS2VG8tn88Jhm4UpxiQgxsp5L9S9T+oTqlRZWPvIFdnO1+Vx
 /UWTRbXK+LA3sAgOd/A==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b192fd7 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=fp1PWjoqImtvLkb4UGsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: wZsfedlzdtZfnYUaz6gKYDaSKabdQRYI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfX30ODULr+OjPR
 ioe13dX4xxWtJr97Zk5qWj5ISvDEZJApRN3vDVPBedUL6i5URTOVPtN5rBf9/C3KaREfgQDbmqq
 Q8riiPuDjViTCPlTDPjvFwU7DInQ3E4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090039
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 12:05 PM, Yongxing Mou wrote:
> Add support for Multi-stream transport for MSM chipsets that allow
> a single instance of DP controller to send multiple streams.
> 
> This series has been validated on sa8775p ride platform using multiple
> MST dongles and also daisy chain method on both DP0 and DP1 upto 1080P.
> 
> With 4x4K monitors, due to lack of layer mixers that combination will not
> work but this can be supported as well after some rework on the DPU side.
> 
> In addition, SST was re-validated with all these changes to ensure there
> were no regressions.
> 
> This series depends on Dmitry's "drm: handle IRQ_HPD events correctly"
> series [1], which adds the IRQ_HPD propagation infrastructure required
> for Type-C MST support.
> 
> Overall, the patch series has been organized in the following way:
> 
> 1) MST controller support (patches 01-07): low-level additions for
> multi-stream operation — ACT/VCPF packet transmission, payload slot
> allocation, and mainlink MST mode.
> 2) Driver refactors (patches 08-11): replace the power_on flag with a
> per-stream bitmask, factor out panel-accepting bridge helpers, and
> introduce link_ready for explicit link-level state tracking.

Patches 1-10 seem to be in msm-next now, good progress!

Konrad
