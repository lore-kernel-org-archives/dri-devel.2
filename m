Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B035E606A334
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:04:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KUI5X0Rp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cPMO/h4j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1B01610E14C;
	Wed,  9 Dec 2026 07:03:58 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D5D7B10E14C
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 07:03:46 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B94Lic9495144
 for <dri-devel@lists.freedesktop.org>; Wed, 9 Dec 2026 07:03:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 kOTmJGgde/fSq6/YRkfO89FmO8+yAUOMM2UAxWMTPMM=; b=KUI5X0RpnL1579TX
 PQ5+Fwogxzk7nS4DkAkGeXnkfaBN4DE1pBpHtsBVeyAGAHmkgZ8C9WiH+6ucPrLA
 QRK4d9e3kJb5lBvgqRWsJx30c6psc+iqOsgT8Md05MlFdYckyPmMzWLQmWa5/Mj7
 y2QAyw40axdS+PgIP4/D+a7eBkCSk6kIZWLAjcKYjFqMr23NqLSUp1dXaFuUhV7N
 r2aotNzlhiuNjt7HfHcTJWnAVHOC4MMMzeTKBoBDSiH0jx7V5FZ/CO5Ydj/WJeLp
 jotya/9Z/Xndfp2fjBugDhX8byijQPBztbkrpHFagXEcggRtCxJ2rDyqBNH902A2
 T1WMPg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jej2j3wy2-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 07:03:46 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b41f4ca1bfso635064a91.1
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 23:03:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796799825; x=1797404625;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=kOTmJGgde/fSq6/YRkfO89FmO8+yAUOMM2UAxWMTPMM=;
 b=cPMO/h4j8KX3wibmRTVjl8J50mI0Ks5qcV03LznWEiJt1IJ+y9jtlzFSvsdDY0w+6T
 3moLW6jXPwPUXQPAbMUeRUWcr2rZ7znVQauuwxpodLAbCBNm3hwSusN9TJW27fX6PFj9
 qI6Ily2X7HyvIn0TllKqgak5A9sR1EfsZShYdJNODdUe8AhE7noeEKv8I0WZktJZwCv1
 xDYhiS+ytKqOtMBxeOgZtWwjs9bs5OMYrW3U/RhM3qe5jAv8l2jyUE3JtexFmi4/EjeM
 u/+LOAFtii93YVkx6zItkdKEIp1Fn1cw9yP3DnCkPi+mqNUA+VZhE3IdwwYosavcbx9e
 5J6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796799825; x=1797404625;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kOTmJGgde/fSq6/YRkfO89FmO8+yAUOMM2UAxWMTPMM=;
 b=gdMUau+vnXlAslFACE6Wn3LVgvhjGRm6Mp5PEjT1ht7RF3drnLJ8qi2UDkRt6MYpXO
 9KxQC7keUk631lZS/WZeQDNCrpLFbn2rK3YW41sVOi8TksVrGgwzxgzL5RVzkLHYqp39
 ObsIOfQmETnw7HPZ4SHdHBjl43P5MCXQXtdf4jHa3YqIie8vSGUjC17Ojn3Z+GybJ7el
 DYwn3wjqctTSrXXuct6VOxMK5EErQ1J01MkK/5/V/x5qy93LWKMUBEbQJmKVUIe4uo8S
 +WwCz2hUdf5s6T18xtHXpTGU8FCDUShzHw7OmpxMfULzIcGkw9fp+G9XZD2C+PtBAr+J
 nukw==
X-Forwarded-Encrypted: i=1;
 AL+hErFyeij6DgKd1xFGyX2grAlD60QWNYaPm188N2/96s62ICLYv2EKKDKxljzD2gPpWgwillbdhXFQeTM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFHfRuEg9etrAHHD7wC9GVxTEHhd4Ub2BZoYnjAQYjdWplK2pZ5
 HiWWdgrow2IqgdC394DdUNtHe3V9mwaTN2W4YHKktacGt3sY4l3F2zZ8exD1onWNovggZydqW6K
 Rt0qzlpU5WdQ4F2zPeIcPrPZ0c3sgBpRKkwsqb31zM53PWp6r3qhN8WjTK2RzIMEX1gxZUkQ=
X-Gm-Gg: AZFdTZdjhdozLfbdVBf1kJxmTM+7TVQe+fdRvECXV2mrtdgyRAfVA84vLR3xXgu0LEG
 IeE6kD6oScW1SJI196DEiDu6guiRr+yu1N0Qofp01ADZmMu7fO1HT9bweINSwDGmMERmRgCQgGU
 oJHYku5PitkAH0ksdUPJPM5V9eN24p5Dur0KUj93Y5qcU9GbjbLlO1apWvlJBub/Wm1dU7e8d8g
 ZFXvIiYIdGFETglTgSx1jUQETKJ40AbI1bWvbUx3P9oS/n1+oIxSYct5yLIhD1ONdTgv0BSPCI3
 +NuNjye24qfX/+VtxmfjUh7pHWmhxxgHhUtL9EvGaeCi1vPaeonAtYAbH8LNAcI38f/7S2+OTEd
 zPnjyCWQfcqnvoyqEkmb5/nZhVtIHTK9iNthSO+JQn0HNvZWb91vf/fT1/XeoOcz0sjWhvED1FA
 ==
X-Received: by 2002:a17:90b:4c52:b0:3b4:c9f8:abce with SMTP id
 98e67ed59e1d1-3b86f3d13a2mr2267198a91.35.1796799825599; 
 Tue, 08 Dec 2026 23:03:45 -0800 (PST)
X-Received: by 2002:a17:90b:4c52:b0:3b4:c9f8:abce with SMTP id
 98e67ed59e1d1-3b86f3d13a2mr2267170a91.35.1796799825148; 
 Tue, 08 Dec 2026 23:03:45 -0800 (PST)
Received: from [10.204.78.80] ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b884b0c9fesm808416a91.4.2026.12.08.23.03.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 23:03:44 -0800 (PST)
Message-ID: <1a0b5d95-3d48-43b7-a0be-2f7522ea839f@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 12:33:38 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/msm/dp: Skip IRQ_HPD handling when PHY is off
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 robin.clark@oss.qualcomm.com, lumag@kernel.org,
 abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
 marijn.suijten@somainline.org, airlied@gmail.com, simona@ffwll.ch
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 quic_riteshk@quicinc.com, quic_vproddut@quicinc.com,
 quic_mkuntuma@quicinc.com, mahadevan.p@oss.qualcomm.com,
 saurabh.anand@oss.qualcomm.com, yongxing.mou@oss.qualcomm.com
References: <20261127072055.2144407-1-naidu.nama@oss.qualcomm.com>
 <b041e147-e27a-4080-9585-df99ae2b64cb@oss.qualcomm.com>
Content-Language: en-US
From: Naidu Nama <naidu.nama@oss.qualcomm.com>
In-Reply-To: <b041e147-e27a-4080-9585-df99ae2b64cb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: FhuTAk5dDaHauhLmJxqZFac6R9Bz07JC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX6vm+JEdlLTGi
 SkhcLXDeYCjRGFRbtDrMpop+IrW9JGjhAE6QN86S31pwMcbVPxOtK6bTeVFjqOgS+F8Px//NAci
 5u99xLfjXiewPUp/vd7G5ASU+6PjimVsQ5TPnM/f06Kzf6GMS+iaE7s/iivH5+G0Ou0iImIxKCU
 tep1GLIq/QQFX9NbN6VrVtUFBi3HcjlsgA4c6j67j/oR8YzMpS/oSAOtdssuENjAyUXfqTgyG7k
 +ob4tNSMkx5gn0paMs9RGrmXdYilRvOJs8gtRL1pnWy5/BS7rpRQjlFpZcGaYJb95GPyv0tcWQQ
 rMrhM6j5mxeIj43v6yHfGZlCqFT0c1Nz9Q8yElMa3IsPSUPvJ5sBL2kdHxV7TqfIRlhxGV2W23v
 o9Htdy3P3I/+94TgNLL6VZv3x75xkm5MRGGpb1BJATQ1wbql6Hk4CY01heYdTmmcgpwKXcbU1HP
 g1cEsBSfxzDxwZMGkEg==
X-Authority-Analysis: v=2.4 cv=XI+l2ghE c=1 sm=1 tr=0 ts=6b18fd52 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=ZOSiu7E6OmFIafZOK2AA:9 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=mQ_c8vxmzFEMiUWkPHU9:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: FhuTAk5dDaHauhLmJxqZFac6R9Bz07JC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfXy2P/KHhTa7wH
 thHBv/G6gdYkTbI5YsRcqXQ6R9YtawUytNgu0gzvf+hhazWvW2LjWZEZ/6n3Ocq3w3ZWRLlsXTR
 xpQXqq6sWjxRfsaHEYBO+mEExUm2vrM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090024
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


On 07-12-2026 18:26, Konrad Dybcio wrote:
> On 11/27/26 8:20 AM, naidu nama wrote:
>> When DP is plugged, IRQ_HPD is delivered when PHY is in uninitialized
>> state, In this case avoid runtime-resuming the controller and
>> attempting AUX access for an already-plugged, while the
>> PHY is uninitialized state.
> I'm having trouble parsing this. I think I understand what you
> mean, but I think the message can use some more clarity.
>
> Also, sashiko has a number of concerns
>
> https://sashiko.dev/#/patchset/20261127072055.2144407-1-naidu.nama@oss.qualcomm.com

I will address the commit message and sashiko concern in next version.

> Konrad
