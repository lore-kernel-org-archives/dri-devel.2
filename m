Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E316606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:43:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZYLTssuE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fDzOSSVo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D6FEC11274A;
	Wed, 16 Dec 2026 10:43:25 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C95CA112745
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:43:12 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG8AwZJ3435763
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:43:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 enKJ5gXW/SVNmIxdiV4DmacW7QNQ3xpOQ7cpIO0o5Zs=; b=ZYLTssuErVi9eDqS
 1W96CYZhBLOZ1W9J7WWGYXvIgH6N8kSN5ku7vqzX65JE/MYr2NPQTMkqVPXxrOvv
 Orp7NR4nmzp8apAFxTPr3igVT55e5J4fG6I4XtyggH04sEwylcObi2WfP24KkAJg
 fhkZEyC96F4wpcw+lD+5mWb28x8xASnObLqH+wwxDQ+GoaFPsUAvFcuGP2J6uPA1
 lwUPm82Y1AINsYOOQ0zgDZPzcsIAo4GlgdBGNUB+MOYX6HYNqe9jMmOiw4YUs56S
 QyVV1IO9ACI77IwBFVloTlwV/kkb55xRGebKy4NhlDTV11oL3GA75kPucVFtfBsn
 EOHG/g==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh28kq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:43:12 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-55e7c8ba388so2436781cf.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:43:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797417791; x=1798022591;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=enKJ5gXW/SVNmIxdiV4DmacW7QNQ3xpOQ7cpIO0o5Zs=;
 b=fDzOSSVopCD/S5SYmaQTMok21y1VOTtfdX0ioGPf9l0HWC5jf6SkrKT8532PBENOUn
 484prA7svY9XIkRUAYXGS78s7eVn0KPd47OLekseTulp1juEO/ZUHDiuLRUFlJBqRi6P
 T/cV2lqNXqPGF69oJM1RjVHBUbM9qxS3JssSfG+Y0xDFjJMjqNNurhP18dzyw2gCSnz3
 2atopcGkhsVyRFHqzqCMok7isEFzJvk9dnVpOda6LzRgNBrS3zX/a7+GplaGWwjdapyN
 ObJMjK0XOhnC1tP8zrxY0jOFqZuJdCqAhKg0t5mKFtM1kVmkZaMeYpmt9v3UbNHqRw5G
 Xbww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797417791; x=1798022591;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=enKJ5gXW/SVNmIxdiV4DmacW7QNQ3xpOQ7cpIO0o5Zs=;
 b=ishZ2tQJVurqpoDK6mnDSDlDVt6UMxDprDBwiYfz8XH+m67YhXs9gOahiebTJMh6n1
 +45e8bjMiVk3d1f9ncTEp6BS80IxVrxcpnTSGWE0pxtX9yuOO4ZkWb+An16PgmTmAkaV
 VG4tOVtl8FQR8uyzpt2Z38aJYRZDsIeYj1rLUgMVKxen/ktm32449la7CvAQChKQGUvE
 boLAl+zirkc9z6XTMKOoQuMLCQCfZyHyDHh/VYIeUjj1pRx4ocAH1TriKsXJWXecmH27
 sS5o8l22HgXuoq6Ms5JXyrHBxmmR6b7EOzhYk0r1pJww5r7ptzusEQvEk5Uq+x9Q5o38
 vaGQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHc0NPCnUc1FtHVNY3QChLL1xEAzSm1HPsiN0MUpwIljTIPvGl51EhTBiaOIuRUwN7xii9emDplr9o=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHaDPDibUp2AkLDRpYZ6GP6h/ZP3qe3ZwNQHKy+4GtKTaIYOAI5
 /a/gY4tOVz3iq+/zYMZqPZjGyt7khXGmyLqHOAuTTnNC8g17e3HR9OucD7bdNOniJkOkyr/hYBW
 vBJ+OLtdIirnRa89Fa6ve5pKqLSxCumCaSYOfL1ReZ6NnIvXEepFnwM2D99Fkmzt5sRDhUyY=
X-Gm-Gg: AZFdTZfnaPB0jkTCqpAboyyr0j8DSkyJMfdDKRvEhrvqQbDkaLrctXeaexYchEXDmNE
 NoqrTthxagKrvobvYeSa9uftQW7dQX2VyeqQgYb08/UW0RrDsxXBCTwetMapIvBepUrY9UVrrp8
 Bwu++cDN1LsldwGux63BZl0m7pcPktBi9BO1337Z50JxTpuk9uVPt0Ga8AU38TS3fHQcIM+Tt1y
 TyrZt6gVQcg1ae4MXmW3hxJSCpstIakKkEj+IFW61bAZmWEhi1XzBMKWy80YXhmZxXzW/H5wdgv
 LLpNt9kdQsT3L0d7x6dCIOt76McJc6DrzGrzuN9Z8mX/ajqn6FIxMXfUq4VaCW9V7ona39gGioW
 sdI2t03k1MfGjguUs1baPW6uAb1FR02ylGxIsxK1YCvmgUn0u+HxWWzvdEK1IFyvbq0GiTJ8cJ1
 0rKgpNzg==
X-Received: by 2002:a05:622a:8c6:b0:55c:2657:9cb8 with SMTP id
 d75a77b69052e-5603de02fa0mr52156391cf.5.1797417791123; 
 Wed, 16 Dec 2026 02:43:11 -0800 (PST)
X-Received: by 2002:a05:622a:8c6:b0:55c:2657:9cb8 with SMTP id
 d75a77b69052e-5603de02fa0mr52155641cf.5.1797417790427; 
 Wed, 16 Dec 2026 02:43:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670e93546sm66360166b.26.2026.12.16.02.43.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 02:43:09 -0800 (PST)
Message-ID: <a75eac9c-32f7-4b03-86a3-e508dd4c0042@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:43:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/3] arm64: dts: qcom: sc8180x: Select the v4.0 DSI PHYs
To: Roman Linev <admin@mswin.me>, andersson@kernel.org, konradybcio@kernel.org
Cc: abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, mani@kernel.org,
 linux-phy@lists.infradead.org, jonathan@marek.ca, lumag@kernel.org,
 freedreno@lists.freedesktop.org, robin.clark@oss.qualcomm.com,
 dri-devel@lists.freedesktop.org, abhinav.kumar@linux.dev,
 jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch
References: <20261216103243.345527-1-admin@mswin.me>
 <20261216103243.345527-4-admin@mswin.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216103243.345527-4-admin@mswin.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 7O36J39PpIN-gk6srT6WqpY-lFIely0o
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b226b40 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=-U8I2oWEAAAA:20 a=EUspDBNiAAAA:8 a=C08z1z3bs4AeFZs7KPIA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: 7O36J39PpIN-gk6srT6WqpY-lFIely0o
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MiBTYWx0ZWRfX/BHtmkVibfiW
 1eWc8J0ItUBmfjpZKCgITccnw7uPzw7VsSTp9Z5aBOhDKxMdTBZQgh9iAhotuINI/ciVEI88w3W
 rdRz2I5hUmXiJh/n4+shC0CxmwPy1CI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MiBTYWx0ZWRfXwS/RPxgkt2a2
 REevApr1bGNJgBT85bHQDYUwf2xVDPsM24vMJnC8U92WQmJ4lvZys+wOrlDun/gzBfjkeG7Jd/T
 y2aqCFE84ui7kIoTHBhEvsUPamEam35BjmzTN4JbXjQ783+QEIH86aInVXcToljqb4mfj/5pEjI
 kwA7hM422gLyVCXn4jdEWDffMckW+XwA6xPLT1hUu5yziQoDt2agVZgvhiSzJy1QFcwXIv3dkr7
 9wF+t4a0GMIANr3ddlmqeyQHpUjxi802q5CeNd4X2+lK/ORekMsh4HkT9AZTslFysAcis1WoH3L
 jFnijAVBWi0GjPIlhRX1HdRLVJGFqe1Yeou+4WABzMk1UnruLXZXeiqd7T1ynRVcOTnJRzhGyVR
 oGHbyAgNOBh1WRoBB8VMvbiOiRKTOT+OAnGMfLwex54kPl69vowwoyGQ+KuhP+1o8XcJp2L4QuT
 dWSw+zDNfEeZiw9ehow==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160042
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 11:32 AM, Roman Linev wrote:
> Both SC8180X DSI PHYs are v4.0, as described in the downstream
> SDMshrike device tree. The generic qcom,dsi-phy-7nm compatible selects
> the v4.1 configuration in the MSM DSI PHY driver. On the Huawei
> MateBook E Go LTE this leaves the panel displaying noise even though
> both DSI hosts bind and the CRTC is active.
> 
> Use the SC8180X compatible with qcom,dsi-phy-7nm-8150 as the fallback
> for both PHYs. The SM8150 v4.0 settings restore readable output at
> 1600x2560 at 60 Hz.
> 
> Fixes: 494dec9b6f54 ("arm64: dts: qcom: sc8180x: Add display and gpu nodes")
> Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
> Signed-off-by: Roman Linev <admin@mswin.me>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
