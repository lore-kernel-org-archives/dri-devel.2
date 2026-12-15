Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA8F0606A321
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JGiYAxeU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IrTGg8IE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C93D10E883;
	Tue, 15 Dec 2026 13:57:15 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B12E10E6E0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:57:04 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD25Cx2573072
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:57:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 hRnSpjkpO590/vblYXb9/z4ditRyAsnQvkCRtwVEELs=; b=JGiYAxeUSTcUD2Lz
 ep1kWjyn+0OWe9F09ZZCnynHdC3VwHSuWfcWgcI6+LdR1lXefFgBMdNRw32+/ks5
 ghqUCm5iirc8cI2AKFh6pBSDXH3kwJY4MJUCPg7M7uyTx72NWi8VSRwjT3Njrbo1
 IIvNt6HsOBToK+HpsPTEzwGNFC7VYlDo03z1YjPHjmhPPXnjs0L7u9G7OjOpu8Ip
 nhP34LW/Rm0pYHx1YoMEKLgHG6RFrNAKVvnKapnE1dyBcyM6AEkagHUsEUmswZZ3
 cduvQW9CDN2No/u07cJP1A+XGN+bzgeY/yRcOCv7U0DXCHKAzqJXdwcQBhQ7mPCk
 tOW7TA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy427v2-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:57:03 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-5360b8cf8f5so1524631cf.3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 05:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797343022; x=1797947822;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=hRnSpjkpO590/vblYXb9/z4ditRyAsnQvkCRtwVEELs=;
 b=IrTGg8IE+yNE/pP0YfCyrdfbLWqgM9s9uQeqql6ntVQqf4QgM4bqj+z83wsLWRe5NC
 KqMgGjIlU2UMmahEaRxK5NCh/7ygwEAZfLr1LbT9QcUO99tQZlVcferEqzHqa3ukRqY+
 5Zfl5OaLVT7/Lu+x2x+iIeoGs2lq0A0aZvK5YX9uXlk8ZAJoaZRHchD1Ii2RpNPnJL2/
 1PKfgBLNJIhSQsCTgkMn9Rl95JO/fuY5TdVDzWbp5KxX/eBvMurO+0vj8RtuQaRRszSM
 Iku5yQUQ9R3FasEhV5ry6bdZHw/rwi9Z9NUNW7qOL/rCNpphUoYcsPTyMoaEJyzxwIx/
 ydLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797343022; x=1797947822;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hRnSpjkpO590/vblYXb9/z4ditRyAsnQvkCRtwVEELs=;
 b=XOwK0kRjGUqCUns2hndV56yRznmFwS3gvK2xvTSYxJPxOyh+PNmBwtR8BnS/H+/Unw
 DLy7xAJPt8oNG6l1FD9z+b1q9nJoGdpepCGUkip8dypa5uayZoIIpj6FYdLAITg3YM2U
 mZpV7LjxOBvVqlOcUWkwoHtHF9A8Futf6FfiW9YSxoryWzZYYDNj10zaXby6NpRqUXhT
 xxGwh0SBnDmnSlHdZT8GXgHn7nkQ2BcUBo90iauMyfmNEYdvMZPHglr2WBG2qlAJRzEq
 /AcOxmc4mehElezN+89gXbXUapE/1sKURzJEEWZDaVPb8VKPTl69imSQM20YI84HB+pA
 SNQw==
X-Forwarded-Encrypted: i=1;
 AL+hErHUqL1ZDof8Lj042uialtwKr4kl1bh8PXTSZMqFdlYRc2BVkMLRs6pMVxNoeO8nPIB0W1QrLefeJmE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHwkxdaGyFfV66eVhcqsbDY0RIMSVqLShwWEmoMa21b3nCUFOks
 fjgZi1i0dac8a0Xj+OQsRXeuZkO+Myq80LFd26BqlJGG+2mhEDCCpiSIOC+CyJEBnTx7LliRKwB
 JSlIWN1WTkfHlljCL56yIKQWixYGQ4EJmsKie21yyTBbQr9jKHOVnkuw4xOppwk1YfoDv7VQ=
X-Gm-Gg: AZFdTZdk1VV4JEnfGfC064OhAtIBpudn66ZIjbsuO9GTjbuaP9EGIfmUnfO9AvavLq2
 giVyUaDUK2h0XiGjrL+6V0Kqyz3j8WjJN0B8eyIgyBiHUlv4LwQyT8of+zH2Wk5J6sBLtoUMFQ3
 lLsd8TBtI5L333WxPEBWTQIBNl2eH/lMJdieRLmiJgShJN88f3Y72B8uR0r3LVlgD7rgCg0lFrO
 O5riOrtW2h0pkvHVz2BL86Z4X8tfE7q5jzoWAEuNGfEWaeaEHEnFDoREeGQN42quG2HRXPFzHho
 wFOmpz5YPgt0lGy8qG7tPeGf4oLhsUlPuv6al1gdqwifHd8elcf5XU5x0F+ZoXZZQTcX7PO0no1
 AECs/OYaOWyuWZGILaVa7j//qyMKChKYIGAAPmjwyKQmp4lVLRcgYt2GD43+u3NUnpAVX1iw=
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id
 d75a77b69052e-56032a43d83mr36556721cf.2.1797343022171; 
 Tue, 15 Dec 2026 05:57:02 -0800 (PST)
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id
 d75a77b69052e-56032a43d83mr36556111cf.2.1797343021710; 
 Tue, 15 Dec 2026 05:57:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c565783ed80sm64907766b.40.2026.12.15.05.56.57
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 05:57:00 -0800 (PST)
Message-ID: <f8fe91ae-45a9-423c-9c4e-ab00357d5a6b@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:56:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 03/17] drm/msm/a8xx: Fix crash with devcoredump on Hawi
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Taniya Das <taniya.das@oss.qualcomm.com>,
 Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
 Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-3-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-3-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b21472f cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=j7bSIOAXblkTJh34fMgA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: aWG1aar1_jEKj1zw5fZjBLGk9p3dfzS-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfXwOaa4FSxAYx+
 /NNZtTk4ruOCmTruyfT6dOFxtndqdYk2CNHKIhsUSI53VIqFMPgApaIOeLs1K1OvArcj3MlvaTt
 4LWUxoIBhfOkuZDWqQ0bI7scpIgucJCBhcu5EOiUDEftBIgD35KUV0gAJ+HYNmsWlPwtBLgJt+v
 xu35AVznXlNjjvQ1nIjaEpKB5kXgBJKt15VI88oxOS5xkQHcC3Pi4UGS5xcVo32r8cd6msxP1U3
 E1HUxutJYC2Rcucjt5NofyCHcWjIJF+2CvBVQszCr6Q5lonYQ75igQVkz6CSF/dmqNCu0idJTpV
 jRHZK52ZcicL+Ih+j6cUneO4/XiZg9rgrDrX2l1u6VNkWlH7/qQ/JvVppJMWmJVawrHuVZjX8ph
 ljUF9D9f+K978qSCW8X8oLN7OghoBcl2jeeSw+At/oK5O8dlfBK4djOMmCEH/rtASD5Ndc75ycS
 YWapXSZUPZbsfMm8QLg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX3K7CM7s2eaJV
 9EfohT9O0mqEIY8xrMpC3FJwYFkjNxBVAsHT4/XvMXFAZxk3fxtAaQpcgyEx6fZx1lXt6QQg5zk
 RlihKxoQz8Gs+7Qyu/q0XmHLpn7F+YQ=
X-Proofpoint-GUID: aWG1aar1_jEKj1zw5fZjBLGk9p3dfzS-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055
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

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> On Hawi, devcoredump capture reads GMU CX registers 0x20415 and
> 0x20416 (byte addresses 0x3d81054 and 0x3d81058). These registers
> are inaccessible to the kernel, so the reads cause a synchronous
> external abort.
> 
> Remove this range from hawi_gmucx_registers and update its register
> count to avoid the faulting reads during capture.
> 
> Fixes: f3816c62a065 ("drm/msm/a8xx: Import generated headers")
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

I hope whatever generates this file was taught that fact?

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
