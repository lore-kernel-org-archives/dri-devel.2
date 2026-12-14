Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0423B606A33A
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 09:06:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LdwlNegH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JHzHNeVc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6000410F397;
	Mon, 14 Dec 2026 09:06:06 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C49410E4EF
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 09:05:54 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BE7Usuj1068716
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 09:05:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 CB2wuJ8Xbh/i1iE/zM0XfyO1+9Mat2W/8EzDTxcAce8=; b=LdwlNegH03RasO0P
 ptSeNCX1m4d7EimBjnBRbakm7EAsHheK4aIp06aO2T13ojgMymVL3xnaRD8D09sT
 OhHd4hLf8yO2Ab4zr7aSmtu5yI7ZLNGBwyGaU8mg0fENuOgpSN39ueeSi83wzC+p
 nOl1m++SeQQMRWUemO0tt43tH0lkR203DfDLd034SJj9n7sf1b0ZYpJiZBKy3iGE
 tkWaXiT9odPLAcQkPQY492UbccmueURQtRqoXbNECkhKREYtZiWTjtD1RdqCIUP1
 J7Is4vwGDH62/F8MNWdxmkSePRSPozeXJ5F7ivmE06PmzkfhIQUzxNofgsQdOpiF
 rDgOyQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt57q6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 09:05:53 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94b036d5778so7247185a.2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 01:05:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797239153; x=1797843953;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=CB2wuJ8Xbh/i1iE/zM0XfyO1+9Mat2W/8EzDTxcAce8=;
 b=JHzHNeVcI+8cKGEuNQUa9UaUE9u9vGzZ1NOLJ6AdibNykMYVb6Cx9VIytea6jLWecG
 hW7lExuRftufBluWZg4tfJxk4bB8PMY4m9HHkpQLHPux+gLhneBJKagX9wfTZ92rgXbo
 FHbfjbJFDHT3vsC1rTWhtijKs0UqIvNuElf9Cw9vkZEOgOB/6CATDrf+2S31hHnRYGiY
 jUPchpWknKHObbXwaLeVedioy03rC5iZXJ1Fz9kLKWB/JKABvTQTCdWerHU/JKj5wtbe
 xw8ml+7/t/0K19lvvQaKxWtor0Eyi7TyGtJjJjRN7sdQ6l5AkvdhEFO4wyd1WHE2Dde3
 FqCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797239153; x=1797843953;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CB2wuJ8Xbh/i1iE/zM0XfyO1+9Mat2W/8EzDTxcAce8=;
 b=g5z9FRMbUSlVjYkHm8CsKd+pnLNOe2Q81rIKoCGWcGPAaM/gQrHxuUVmwIqhbC05R4
 fWxAAjjA0R3RqXZnCekDsXetPhDiZueohoDv79nwpLFB9RY3eymwN1yAlYJYDXtqNX+8
 75z6efNqZJDyqzqdcThckNAgMHqUQT8QHKMXdSuctOoMd7tEqMej57t43B5Mi1Eyuowb
 4K1dRNwGZXv+hIZtVp7WYu2AIYS/6b9+BxYhspTj9sdQMlKjgW4Owq/5uVvOFc9sHdkB
 lI0sLtw9fMsK8YeFUSjgfTV+TN9DIHzbWKdhsCVNm6A/mHTte20r4ahgkXsB5Dwf3Ll8
 13ug==
X-Forwarded-Encrypted: i=1;
 AL+hErF/bexhAnFI8lS3OqCTpQnhuLkD0VLfshg9dtWqGySxortyx+w+WAMe+nANXT9ZyiM38caaUg1ovQY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEy3BbIQkBfcf14rOFZ5a0bbOhvV4fDeY2bUkYwPsQOsH5NDhad
 2Z3iYoM/nE9Dx5eJAIwlOUhAZoJRDblDRxLyuWj6kNfYgYwJMvIAZn9ugBrGcsdE/RIixYV1vgR
 PmVtb95pq2aZ3zhCxHvwRdRjzcejYCPH5v2RDA76LCQEcEBPkT1SC0lE3Xh0wj6d1dpHFm+E=
X-Gm-Gg: AZFdTZdnTLKCeOfDGiDmwRa3H6qE1bahSySIbC5+I6iF5kw5yrj6tpxhkTE0rn9dcgy
 zUfpIb1rX8Lj8fJmiwSa2LfJNPOLEZAOJkbALvMEw9N2aUjiLTRD07UetDvqv7s0o+4x+la4PP+
 7EcXaYVNA+nVYAwKzxu790/H4o0qPKIUgz1eMiq+FJVGTgyHAKWi1hErEhzU0OMcq5KKIqNO4NT
 yf3ER7Qn93WZ4QrlbZZOPmk2mEe+QckWOGTJt1QWWLAyeE+Rt/ohmvT0hP1WAVpEGcnerKHh/Iv
 6XKNFKej9ay4LT8cyxlwe29dN3w7yAhUgUfbDSzxFfwfDJa9DCNYIUgllvE7G55/P61S29qO2xD
 EE7ocCGHKd6c/RV1Wf1wGyq3i5uUpCXnFvjAh0WSAPdPDEMOJS1GPtdkL85L97IEujsWBjNw=
X-Received: by 2002:a05:620a:561b:b0:94c:9c7c:ab5c with SMTP id
 af79cd13be357-94c9c7cabaemr183132385a.6.1797239153045; 
 Mon, 14 Dec 2026 01:05:53 -0800 (PST)
X-Received: by 2002:a05:620a:561b:b0:94c:9c7c:ab5c with SMTP id
 af79cd13be357-94c9c7cabaemr183128385a.6.1797239152499; 
 Mon, 14 Dec 2026 01:05:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c40e0f148fsm1920212a12.28.2026.12.14.01.05.48
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 01:05:51 -0800 (PST)
Message-ID: <e9602a66-914d-4144-aa76-97fd0d9826f7@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:05:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/2] drm/msm/dsi: reparent the DISPCC link clocks at
 runtime
To: Krzysztof Kozlowski <krzk@kernel.org>, Yong Zhang <zy349931@163.com>,
 robin.clark@oss.qualcomm.com, lumag@kernel.org, andersson@kernel.org,
 konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, abhinav.kumar@linux.dev,
 jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
 airlied@gmail.com, simona@ffwll.ch, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213232043.9933-1-zy349931@163.com>
 <c115e689-f39a-4a7c-951a-37a8906b2726@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <c115e689-f39a-4a7c-951a-37a8906b2726@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1fb172 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=yVgkzcpbXMcUTM2A3iIA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNiBTYWx0ZWRfX2+AQNgVteleN
 YfcvfDj5hX6AvzkgqXS32ZFO0Zg+4V/87VsmzvQm06capHEgrMrQbf2b7LWf1GMq5y4iSLZEcxI
 NJ/vw2RQZnW+GZrQ/pOOdioz/ETJFEETPou6VJbgL+yRviADA3qmmtO/I5ktiJr47dJphJw6NTv
 ZFmfpZyyl3hb1Kc9FJMaDbcVJrGskPBQA+EihXMnKLdrqX+Ccz4pxQRDyrtRYgxyH/t6nIFCDOB
 myFk3ftsfIyGXz/4+yOkButliQV5SQE2OGDW+3b6/uxI5yLSsLneQIzxFQtZhPMlUTbhIb/jD/F
 z750eQeGiVauWCoDx0yCuqYnMhwlO4Ik+g0psB95lQtDjgpz0So9KmEHK4YRgo3zBiVdzn1H+Sr
 R/WvWI2xTBctMSExTuaSOif1UMc0E4NgfGNxNX6AWGYU1T/dx3kVsoSiqdpRWGR/9e5cJQ2xd9Z
 tmxOL4Yy00U8KzGZvjA==
X-Proofpoint-GUID: DOr-DMF8C9-VCfRC0DMryYlzvq5HJS8N
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNiBTYWx0ZWRfX/Tq6S6fNurBZ
 hZMe1qPqKbKk/040+STKZ28aq0i4JUbZhVPYo6SwSBA12nxKZDDhPRsMlUKiqfOSYB9XTTPsMcy
 Lgbc+sNyPNA4KAEAqju83nV/9yf1LJE=
X-Proofpoint-ORIG-GUID: DOr-DMF8C9-VCfRC0DMryYlzvq5HJS8N
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140036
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

On 12/14/26 9:51 AM, Krzysztof Kozlowski wrote:
> On 14/12/2026 00:20, Yong Zhang wrote:
>> This series makes the DISPCC byte and pixel RCGs reparent to the DSI PHY
>> PLLs at runtime instead of through assigned-clock-parents, which are
>> applied at probe time while the PLLs are not running.
>>
>> Patch 1 moves the reparenting into the DSI driver, after the PHY has been
>> enabled.  The link clocks are not enabled yet at that point, so the
>> driver prepares the PLLs around the mux update and the rate changes and
>> drops the reference afterwards; the link clock enable takes its own
>> reference.  Patch 2 drops assigned-clock-parents from the DTS and passes
>> the PLL and RCG clocks to the DSI hosts; a bonded slave takes the master
>> PHY PLL clocks.
>>
>> The clocks are fetched optionally, so platforms that still assign the
>> parents in DT are not affected.  The new DT requires a kernel with the
>> runtime reparenting; the DTB and the kernel are shipped together.
>>
>> The dsi-controller binding update that allows the additional clocks was
>> posted separately.
>>
>> Tested on the Xiaomi Pad 6S Pro (sm8550): the display and its clock tree
>> work, and no RCG update or PLL lock failure is logged.
>>
>> Yong Zhang (2):
>>   drm/msm/dsi: reparent the DISPCC link clocks at runtime
>>   arm64: dts: qcom: reparent the DSI link clocks at runtime
> 
> NAK to all patches from you till you slow down and read the docs or
> tutorials how to submit patches upstream.

Likewise Yong, I'm dropping all of your patches from my review
queue. Please have your LLM read the documentation thoroughly
and have it scan the last 10'000 messages on linux-arm-msm to
adjust its behavior accordingly

Konrad

