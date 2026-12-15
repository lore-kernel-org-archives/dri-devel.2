Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 612AC60A261E
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:57:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ltw8I9Iv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xi+xyA1B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C4C9E10E047;
	Tue, 15 Dec 2026 14:57:25 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 03CD710FFB9
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 14:57:13 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD1VYk351413
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 14:57:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 9Lee/hSAfavKEZVTKl+wY6Kizsv3YbUwjBDOgWzhiog=; b=ltw8I9IvKvtnF9GM
 7LfdkZhk4MNJYuQFHPTQJrH91arjIoglEMxOYwSpbu3L2lbx4IiTS0Wd9xr3B/1W
 zxsYeVEWb1ZATkXdaFNHln/N5FxUrtSyP2jcKyDHVB0FjC4ZyWG7afSFQhkkK6uY
 08fMpjo7Nt8hU0X5pTDyZ2JNOkUK6R1uTI7a1yZPZ/Yj6Nl44yzhzNGQXv7SCiLF
 RojLRBQFft28cxI6pa5rtb8EYV28pkEgB3eVUzWRU2kkhKAoivEjO0vANB4aNi5a
 /mHHoQQzrTTTBQtqcsdqpWmwCWpCMxBpLzTWbdDQow2CxY5cGOQBkPsMfV+4EEcg
 u/K6QQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6guxyu-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 14:57:13 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93f1f1f2ecfso10961385a.3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 06:57:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797346632; x=1797951432;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=9Lee/hSAfavKEZVTKl+wY6Kizsv3YbUwjBDOgWzhiog=;
 b=Xi+xyA1B6gp/tjHR2eGIbSGsCyyGQZ5wLj4R2qmokRPqfvzWf9Nyv0yMniKpw44DNI
 KksR+mseqnZMwAWvPesdcDXD7ptTH2uz3aDOOa9bPUVLW7GdZW6Z26tmXk6boi585Njl
 VxSupsabgB/ipMTqDBwwdOPcHthqGdp5PigukKjAoUoN/UDJ4YMbN/gOMtxWWpdNyA4s
 PmFXCC6tXWSAnwsE40rZc4mVg+/ZCs3TB8vTnE/6Mt/7Yg89JxPjyVwDlus02//Zavi7
 q3J+Ql9m56ciM2A5kRFUCsck6+2jFSiDNPmxYT0NwAAcCgSr2iJBI5ANI54cw96WntJD
 e8AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797346632; x=1797951432;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9Lee/hSAfavKEZVTKl+wY6Kizsv3YbUwjBDOgWzhiog=;
 b=upBm/w2EcLSATFYYddxnDr1Hz7IE+6m3bYbTI4Q8P2P94yNxVNkIk4/0z+bTCpduvO
 EGs4JVMcYfp/Q/2fkoY1+sIAYHrcAIET+4rcbBiNFVs4+ewkoqvxLk+2Vce5eWDv395t
 fBm74sqU8bLE3jklkkJBX3i1K802qbWW0u5AhNQETZeFw7VmzASrqrRl5o+Mi00Y+cKr
 WX1/ICxli7QxVXtQra6FSZt+Afbxah1t7t5Ey4bi0Lmq2dvVybT5xFzUWN/4tm6TCf8G
 xqpMNbjfxqWVz36IJYF1+7mZUOF06HhKk8/Chwmky9O+elNTGaf/0NdG7lp1Q2McTO41
 FMYA==
X-Forwarded-Encrypted: i=1;
 AL+hErHf5zh7ZyNNtvwQwTtylMXAmDfu5QnuaJV7zCWqmbyym9RR7lg1FDZSD8fpFl0rufQBAw2Ys6Xau8o=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEGnDjAI40/+FNXjskyw7ZBFPVMEu03hkBGRbIjsUdyC2GsnqKx
 Se0DZwwbhpVOwbn/Ni4GCKUxY/9BrYM06PG4ekETQ5TOu85udPWUtjiEGkYAPnW2VC7a+eF6ksa
 9lsbY/lD5Vyer6zxH7mdCyaRf6jbQ00KuBsfB/+0kpDGKvVxVfck4Pqpm1P+K+UNl3w4CBKo=
X-Gm-Gg: AZFdTZexcxAPTXSe0uVA8x8X4tsvu1/IhWzgXvgGfUMZVNfJohamglzy8IWHUEdCL7v
 6OFsgR4Q4MFv4qqGz2om3fsaylDVqmf0EXjocD0q7ON/+mWLBTkz725DDOGyUJUG9CJ9q2dRAXP
 zPuG4sP5cpL1vrND77pmnz9+7MD1uJqlX3MpYMTceUfNzEWiRmnK94DIECltgGngh0GIoMyc5ob
 0b/TDFxydiSDo93f+y32oikNoLulTdNHSSX6tWSAvl7cx/ZVqMUi4xCNwit7yc7wvUHjYqCiJgm
 jdn1yry4+99IlQ6ZTazKlTLINGyA8zdGMLogZOtPygj2gOjoHkMfJ+V+6/181vciwL8wnxul4A2
 PXd0wOkfkhd2OuUYUySJlnbQgMS5syE+quuqQDjAnarxjbhQjcEYpQTHXX/2+ddKurREuRo8=
X-Received: by 2002:a05:622a:a909:b0:55c:b745:bcc5 with SMTP id
 d75a77b69052e-5603018877emr42666591cf.1.1797346632450; 
 Tue, 15 Dec 2026 06:57:12 -0800 (PST)
X-Received: by 2002:a05:622a:a909:b0:55c:b745:bcc5 with SMTP id
 d75a77b69052e-5603018877emr42666161cf.1.1797346631807; 
 Tue, 15 Dec 2026 06:57:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5657367282sm70741766b.8.2026.12.15.06.57.07
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 06:57:11 -0800 (PST)
Message-ID: <f2475507-82ad-4ea7-a653-42012cee0add@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:57:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 04/17] drm/msm/a6xx: Reject malformed GBX RPMH tables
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
 <20261215-hawi-gpu-v2-4-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-4-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfXzda0zA6o3cKG
 wacYpT3o889vZLUlcsxW5gJwrZRFH48dfYVIpgurhd+DZzfaO/k31bEBRfD79XuPxHDGiZnM4TH
 qUhtPQxPX3OiaO/ew/pVNKiuIRtl2cc=
X-Proofpoint-ORIG-GUID: gnoLfO27FrOU74SGaHV4SkyqvuaqX5SV
X-Proofpoint-GUID: gnoLfO27FrOU74SGaHV4SkyqvuaqX5SV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX67gHrQbq88FA
 kNoO434BKPbxhL35k2Y674hLK+XZ+3hU72sKTfeNmdjnNYzcytdbVNwsYo3VNFlFKfm+wrq7RjX
 H1ofWz9deOmOeCWW1Ju6UK5ZDJPfXY35s+GyF1eaI5POpNs1INdU3hQ5q+5EuTfT52B/x4UVAWo
 jV3hvQdbOhxoIdi8KZi5NVNiW9iRtFs4lohCl1hNgsehe7rFxkHdB3NYjPwwMwRL+vInrqCk2/Q
 U7H3hmJ8PssZSLCaDh6ey7QH8riX/IeVCCd+OmJEJ1yPK/Fc3t54LA/Q2imc2aaIJVtYuxA53qL
 7VbBY3FbTkdWld2PEYT/1ZCeWDWmic0H8KDuh9/9FvdPAK+G4nTt7dOaq+UaizqOHR0JHw9hTBb
 YtkLMkuskDMdDHQn501pt6TRL9C71gucvZxH0lF7Al7gTFsxhUWbQl2FPJQKZlWgAKQw3yyNDNb
 mmCc7BMAfKsJHllWsxw==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b215549 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=D2fHGdhFf6W2W7X0VRwA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150059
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
> An error reading gbx.lvl currently disables BX voting silently which can
> lead to hard to root cause issues. So, skip BX voting only in case of
> -ENODEV. Log and propagate all other errors.
> 
> Fixes: 020b8eaa1db8 ("drm/msm/a6xx: Add BX rail support to GMU dependency votes")
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
