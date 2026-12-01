Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E36E606A689
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:29:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SP8tCqC2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NzT2uPDe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CFA1510F9B1;
	Tue,  1 Dec 2026 14:29:17 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 22B7410F993
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 14:29:06 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1D1Mc72654696
 for <dri-devel@lists.freedesktop.org>; Tue, 1 Dec 2026 14:29:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 QhLwyYqxowFBZ5mCyG6qrv5mL8VNFZWfa0/y+5cZRFk=; b=SP8tCqC2J6TtRZCy
 K+dxlUNsOtBvLG2IGHUXX9HBwW5LWbF1EEq2o/ByvIX2XxH38Xo85fBWnR3ReBU5
 BuGBgU+sqmHlS2we8fOLY31WNCt2fDFkVbCho5xX737Lf05SN4mqqaOIW6l1lopx
 tq8O9/YzjdMdkYncl6QZXOqM9fbPtuGDoO7Wuv/vvNEv1zuKRxVs2xM+lK0P/wYT
 7FKpduFU7wiNAfAPgCruP5fcgg1rIQpHPbi6e8qvNKB5o9hSbmfxjbqGshFC3TfN
 vhXwAGBnxjDzTDZbaJvXE9DGi+IjUSAuUotq3kSx1vkhQ21xFg88ixvkA3B7vE7O
 nIt62Q==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com
 [209.85.221.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb62rsb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 14:29:05 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id
 71dfb90a1353d-5ee002e05f9so470495e0c.0
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 06:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796135345; x=1796740145;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=QhLwyYqxowFBZ5mCyG6qrv5mL8VNFZWfa0/y+5cZRFk=;
 b=NzT2uPDeShJEwrZOMQ+nrCoad6QEgOiTr8+YAVXHagyCL9zWP+BxVEdpKq36ZWmUK8
 o4NNHFF/nt3RvlIvbJ8Y3ASIFt5/DxPwZR5404wcejEM6iZQ6D8R1WmUCYu3VIX8gNoI
 U/TCmKn2i0Yjwdcv1301kP1z4Tc4d3t2z2U5XEsOJAgvDwsuMSeG1UxGCoXxiPnxm3pS
 hCWWc+59dvJmDZxCNvWguKO4VRn9SXRqSTBcXzR2Tyq7Ysb7byF4dBPmSHjR3yOXQ5EI
 K7yhmPF6lDlpMkm1wmUg57+G1cHR4esuDt7ouj8eT2uLlD08hMR341Ks4Ev/gDpdeEtY
 gOpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796135345; x=1796740145;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QhLwyYqxowFBZ5mCyG6qrv5mL8VNFZWfa0/y+5cZRFk=;
 b=G0Aw3XdZ+HgL9CQyNDKG1UT5CiBwRKo2MCz4pY3HwKhIN8LFMp1z61h7QUmV03I3vP
 7y/fA/2I5S8x29lRQlikDBMumYngPMdrZM7TNr0U2WQ3iun2DPxazAux2eZV/8sXFPjv
 vCUee02SEz6NP0yOJ2vw1/oQ7qFnJaz9Q94IYWlLGMk9PDo/KAPW29niN/Ay18GhsQHP
 QrDCGFc+pxaNZ/qFRj2JHhvgxG/sYLWuK2U/ZVMXwW1+CEWRvqAxbk5ZabGD1BSZF1v2
 22gLHIsQYX4M4HWn1MFLIaTfokK9iKmqfeYJdSK1Z0cr/z+X8KqExbTtSZSQw93sN67d
 qh7g==
X-Forwarded-Encrypted: i=1;
 AL+hErEbK+lGoIwEAUR6Z+XpTy0G13VGUsQDn7hYS5ySGErKdZ/AbjnUuhIAVs/Fv/uUgfQq8MrDmYNTjHM=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/hP/L1SLB7F1vXisz+x3kJ7Zy1YqVi/jeeoVlvFP21wVslPrTI
 dANtC/jmu/FXwLuByQ59zxTYsXdlOkaCGeLs1ehJdyU6Z2JPG95p8Lbi73v0R2IWLm3IQj6iPYE
 /RQy+Z89MjqgxQdR5GcmD7JF5Ki/ey4SlRMRA/KduCTnF8qPKwPOKh/3PvTV4MeJ1CpbQsRQ=
X-Gm-Gg: AZFdTZdb8PH6WkYDv9mHxqnsZBiT2neJbX3DPPYGhjFuyam21vEy7xFDD5Q/e63DMPM
 u0l1HJmre1MDJ/dEr0o/eGqJT0spQd8PvYou9bkGLFBgzHi7Cg7t9wk9D8EJhPHOPPf7P8uTADN
 Z9VWUT/nlxI/m4dpAV8VX7a4PodlDNNE6JJ+p8GGZHLREHYmOaVsojao2+ZBbNQQCW1aMZZzAhE
 Mcm+6BQxo7kYSZt5Fb+jMDSwMNGT3r20QQR3BT0aKVVzOyXYwT/C/UEVy/vjtv+Am4e447yP/Hi
 Cp0taVwvPnhdEw4EyResIjHBzgE1PNEf060d9XA3ZTFSzE2VR7/J/HTEHVWkt5ldDBLs+BmEAlZ
 6UuIYsByLsaCMiHZce7EyUQf7rJEkn+Am3/C8XQUhL6cIYU5BHZWWzP60C3v+nfWm9wfLhA==
X-Received: by 2002:a05:6122:6107:b0:5ec:e6be:d626 with SMTP id
 71dfb90a1353d-5ee8ae0f76bmr27607280e0c.2.1796135344623; 
 Tue, 01 Dec 2026 06:29:04 -0800 (PST)
X-Received: by 2002:a05:6122:6107:b0:5ec:e6be:d626 with SMTP id
 71dfb90a1353d-5ee8ae0f76bmr27607240e0c.2.1796135344103; 
 Tue, 01 Dec 2026 06:29:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513acfe25asm1262054166b.11.2026.12.01.06.29.02
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 06:29:03 -0800 (PST)
Message-ID: <5e5ce92d-c33f-49fe-b6cc-47f789759bef@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:29:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6/6] arm64: dts: qcom: qrb2210-arduino-imola: add DP audio
 playback
To: Riccardo Mereu <r.mereu.kernel@arduino.cc>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Riccardo Mereu <r.mereu@arduino.cc>
References: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
 <20261201131212.161224-7-r.mereu.kernel@arduino.cc>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201131212.161224-7-r.mereu.kernel@arduino.cc>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NyBTYWx0ZWRfX7n0u+GTknKWz
 qLkqwJcetUpjNBk15z6sf2GfU19vO9G3jNtMl44W35ZuvaClshQZVi1modBzaigZ+ag2kmtcIod
 /PxUbQKynPq3d4jdU0z9BDTo6OXVrkA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NyBTYWx0ZWRfX44x+xOGZsgYg
 gQ+SW7Cu/VgJdEmNuVgI2V8YVxhslXhvCwj3NguxV9DpauD2aHwaA2VW77fvz978qb6kPV+wCPb
 o44o1mb4B8wpeXSlNscBUfK5JGj8k0QpyvNaROA0FHArbwGpa3xWw0iV5lkx7md8ZFjuP+kMU9g
 xZFNIeg02o1+nOYfvkllFt6QHaZalF3rUPZU723qxd5mZskHfDTlUsL9kKFIlWqAidE+ekHKANg
 rh9xe3BGhuT7Zux5A4gA90YydXK8sFIrL7FKRnZt3jbHkRZebID7KXHNqxNja7eeHlLaSqVpbB8
 EIuyAKY+phOswdwOgFiiAcwkWSF/R3Yra3BU3MiLpY7rzWATaV1hMPc93WlFTdMKnnPv0vcVEav
 qxAwk0Vw9byGXAmEe4lVcT7cQHYoRl6tgrgKXL/2rH17JUlGgaM41jwfvLdJzw3osHksK2NlJ+m
 S3Em/hE/vTt6tKrbdpg==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0ed9b1 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=QRcJuNPln2B67cfwCdsA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-ORIG-GUID: i1MYfhrDXFTJ66n4Sy5gI2FEDe3pF1pX
X-Proofpoint-GUID: i1MYfhrDXFTJ66n4Sy5gI2FEDe3pF1pX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010057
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 2:12 PM, Riccardo Mereu wrote:
> From: Riccardo Mereu <r.mereu@arduino.cc>
> 
> The UNO Q drives DisplayPort over its USB-C port through an ANX7625
> bridge. The bridge takes audio on an I2S input wired to the LPASS
> Secondary MI2S interface, data on SD0.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
