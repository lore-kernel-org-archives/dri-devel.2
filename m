Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 860EC606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 22:18:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LX1YQ/JW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jFZ+2yfQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D6DCF10E192;
	Tue,  8 Dec 2026 22:18:41 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 24E1C10E192
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 22:18:30 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8KjwaD3868121
 for <dri-devel@lists.freedesktop.org>; Tue, 8 Dec 2026 22:18:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 teJUeSdqo/sh2oKjXZSZkmbzj42TcUiCQUqSmPSz4pY=; b=LX1YQ/JWTyNf4ZnH
 KqmRjndETfyPoiChc6YPgp7WO53hxZQHDJNecnnhEOUd6b8ps0RNw0CTg6aTjRI3
 jcYa7UF2x+C9ZU7IFHLbbHv63B0LH0zsmOJit6RJZedgRL38CnPA2CMT6Kbf9tNk
 Zyn9f6Rs9vTvirXG6lyOlcfoaKBMCjtoJ1HaBn/G30yDaWuJmj1FrHT9B2Dqa3v5
 BtXvLcU13dK9N116eBRgeOwE0rzW0zcSSWAZRg6VtqDua9mhMUj/T0eLD6uCJeHm
 QZVI48QpWxO8W9QraHFoiRcRrHGBMeIhn1wP3Yfq42Foaszfz6vp7F2z06ZRbT4i
 9Y5gXA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh18p38-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 22:18:29 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-38751f8cc15so645271eec.1
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 14:18:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796768308; x=1797373108;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=teJUeSdqo/sh2oKjXZSZkmbzj42TcUiCQUqSmPSz4pY=;
 b=jFZ+2yfQzXYczfgapNrLx3VAKz7WwGjP2gacgIY5C/EPZWkefolTGk1x/ElPpWvfxN
 26JVCVThbjNTLWX9djbRdPhCK7G/b6Jg3mEN8GhCZNOaW0HLmXOs9qCy4fwDapIuC+8S
 z+cn4ULWu4nR2KHxzHiVPX+4zppBOw2EaNcrWBUMpffOp1RoSTIBCKzrah/CepKw3QLR
 cdIJDrVbgXaWy+7wh5aGOxSrpBNqeBGrp5/BvB7/KYYNyB5ayaJDcCU4ZdWQdI5+Kbl7
 iiQNpNz1uWta5dKqZYoHTbVzHg2Lt68wywsLWP/YjV1CAF0ful5PcQLIRXpq1vnrlPQR
 hi8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796768308; x=1797373108;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=teJUeSdqo/sh2oKjXZSZkmbzj42TcUiCQUqSmPSz4pY=;
 b=LI8ZgsptH01m838UX7sDkMCWNQwSxepIzA8sL0e8IHHlTLBNmoPsw2D/1isxzWBL5t
 ZxB1x8CEjeSODn917PUe2ysH8Fdjynfrh0gOfsafjPjeOGs+YI64kap6ZN0DTNeRASph
 rEuWjWkwb+YhvrCjByXU38Fp/yTpFC9GjhbAe+Q+6uCTtTLSVCOG3F4uGLSTFl18BzIt
 MjWYr2++5AlgvRNgpmVnqp9qffhzcYvvfAmi0hhL4zeSv+9VbOWTiaItDJnY4MFpiZxT
 ouQjOnlJdw5vXx6prMb1L+sOHVuv8+jfgG/SnCAnamH1odlmkmi99w7TY99/tjhipbG0
 o3gw==
X-Forwarded-Encrypted: i=1;
 AL+hErF5YAEeu9sw15IxdrVvcj9SarPiBoRdGv6SOIdxiJu+vRKD/Zvf6wA6PKmAqDsZa1PpxDqug+Nxc2c=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHYyYN5HGyQnvmHAh8Veaj4iU7sHmqzaQf1ahoX0TC9Gc5Cld4z
 atItjxJNAXvVL4JlqByqDrmr3UOpghfEm6TF/OzHNkeMrHkGTTBbQNZJHk5DROGeJvWjOmqB1Jv
 /IPl3T4Wy5ctgH6WzX4lrLIyw8mD6pU2zqg0rBI2bIpc8/YqmXt9DlzoERqACi1kamsH5bkQ=
X-Gm-Gg: AZFdTZfXK6jk5UOJRwSCwptjZi713YRH4sOkRed7r0YFXxSO38vtjmj2Tjq284D1g/T
 ngZZCg2MgMpiGXcwUVAsIflv049bhX20ZmJEwVwTcMTdBDxEqAZSomnIZ0/ZDu+9xCvDm9Iiau3
 cMocqtNDINZfBU4PNCiVkl4482LVrEm3hkWVhrsgPt5C7qNJGU3MJnWFOjKPdJd+N6lWazt+Vsp
 lP+a+DnK5pIGDjXSzI5LITFyLofyab/RNc6tZNuTD8mqVnDmfXetLlY3ApBasEN2zP7E4Sq2iCA
 Kk5t7i2wWnd3CVZ59RNnMcbl3SQZeOyYjz7lK/Z0oHX/BDRzK2A4jh2ie0Z1jO/LnNkWO2Mczm9
 L+Vbi+M04/shqPpqUJXNRBIdD1B3yXPwYqgjUwYSi13cAfqdyS2rafMamWJ6oix8262HEWFMBdl
 4CJoL/yrmu3GXfKBxVWyykDg==
X-Received: by 2002:a05:7300:e5c2:b0:358:3426:d601 with SMTP id
 5a478bee46e88-389bc408b77mr714317eec.2.1796768308213; 
 Tue, 08 Dec 2026 14:18:28 -0800 (PST)
X-Received: by 2002:a05:7300:e5c2:b0:358:3426:d601 with SMTP id
 5a478bee46e88-389bc408b77mr714298eec.2.1796768307715; 
 Tue, 08 Dec 2026 14:18:27 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389befc33a0sm786083eec.23.2026.12.08.14.18.26
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 14:18:27 -0800 (PST)
Message-ID: <2b9f9b94-b37c-42f7-8b96-98c06e5040de@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 15:18:26 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] accel/qaic: Free the DBC buffer on management transfer
 errors
To: Haoxiang Li <haoxiang_li2024@163.com>, carl.vanderlip@oss.qualcomm.com,
 ogabbay@kernel.org, jacek.lawrynowicz@linux.intel.com,
 quic_pkanojiy@quicinc.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
References: <20261128093322.1217738-1-haoxiang_li2024@163.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261128093322.1217738-1-haoxiang_li2024@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: PAKIHRniNLo8zVFZvvSmbFJE05LbUqqk
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b188235 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=Byx-y9mGAAAA:8 a=xihAb1blScg7nVjYJ3oA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA4MSBTYWx0ZWRfXxrSx5jGSjzEC
 vAIwfiz8JBIYILoEJ5DZ2pNoXx9Gm/l+yBU3ztociQgIXJ5HqKTXshVILzMUsxcVLoNOYZ0NnjX
 nXp3jLCRGmdK6AXO+OEMN71XhR9xZsZO8lEowPyx4c4HvCMQeDSyMC47D02V5yWLYR8hPN1H8Aa
 BGion/PzZ/9gg52u3XdRuq/3WkAOpF3FblqBtuTXZj8Xxakx4xU5vOd1nRdntOhh/cRGBZRf2kt
 XFIT5LHr3rfvE2xeibBxgPc4Lf3eJbFQzTEFHyez6Z0Yk5p4BOax3rN8jJk6ml2q+CK5qQ9GJ/i
 FXZfOLsEuhjfoqWQWB6CVW/Q9NW9fXJPZrnhdi11KIbdszaCp/lskQB9G58jSVj4jTv3Bp8TMAZ
 jFDu1Ebmh6EhjOzBrO5ihNlmFhVMpq2CT07yNBE6wtNUOaoQmcfFfdrAsk+tBBJARGCyyB1Z9Jm
 E3Ny+dHB6hnPsPgkDVg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA4MSBTYWx0ZWRfXyZbZdLrSfrVk
 kFWMWnsnG/V6hog6nI9y2khiC+EaVal+VQOqE1xVl2DTl76c0lbihkAMKt0g1V4j+/10jzNY+Zy
 TsOH9RQQJ2JEkLBJUjM6GklBs7xG8Io=
X-Proofpoint-GUID: PAKIHRniNLo8zVFZvvSmbFJE05LbUqqk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080081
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

On 11/28/2026 2:33 AM, Haoxiang Li wrote:
> encode_message() may allocate a buffer in encode_activate(). The
> buffer should be freed if something fails later in qaic_manage_msg_xfer().
> Add free_dbc_buf() under label lock_failed to do so and retain it
> on success for here because the buffer should not be freed if no
> failure.
> 
> Fixes: 129776ac2e38 ("accel/qaic: Add control path")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
Applied to drm-misc-next

-Jeff
