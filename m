Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC69A606A334
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:18:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZlXxUlni;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H4aAcP2f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E3D7210F148;
	Sat, 12 Dec 2026 23:18:32 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB79610F13A
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:19 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCIbPaq1650791
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Qqk0b1WA0wsY4CvxUayIp5m3D7m09Y+/JSBMjOJ7UEk=; b=ZlXxUlnipGE+6lK/
 PMG+aj1O0Gffh6SIsQMvjMpcsx1jRro4D+qCTd75otKYLF5/gaC/fJtge+f2Mkvl
 zGQPTPWdqEpPKI/GGOtbKn0sVtORdq+Erp3W93nA5bRvmnCZ8XIqO+ddomdFBytp
 gsgwuGKJ/oSAlXoAcpSNVvGeTPeYE8qgO5fE8r5ldRpHE5+8KSczO0JZDxo3i1/2
 ACSmrzWm8AuCOA0T64/1Fhn6wYSJBdSkNSVdO2yfhYUv8APEXR2ORpxzHSTBO1N+
 mDhFywVg9Rp/X7uYwBBTOhBdNlmy73qcFYPzWiEnQ66ZxmPEBS0XxXq0+1uiSw0M
 L79rFQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk61kn9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:18 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-921dfb7ca12so43434756d6.1
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 15:18:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797117498; x=1797722298;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Qqk0b1WA0wsY4CvxUayIp5m3D7m09Y+/JSBMjOJ7UEk=;
 b=H4aAcP2fzW7qgid3JrofZWsE3DeZ+54XVxGQIBSc/RrSDgSN60gNb5BRcGNqKyOCSw
 SaccHvCUTmevA03vKSvFjI8gRkz5ClTRYvRwD3LJXPaGnJ1ICWWAcMvMQUlMkeljlQno
 nLtatatR7XgfjZV5RmOTdmtNHQGg15ex/baZ7OjCBS81BdhoXegSeeJcrR4Z7VRQZmYk
 V+jaZgzhUl8SIOT6Y/32/xGRVyMjyYTZNdY8WM5hv7v03sk+rbvVSPzuFjTEzXBYNWP8
 DcTWFb5Hbr8SY/S86JB4TVxqT37cTKTqAuSknzXyUfi3qzhPQkFccNsvP7Hau+sGKd+X
 KPmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797117498; x=1797722298;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Qqk0b1WA0wsY4CvxUayIp5m3D7m09Y+/JSBMjOJ7UEk=;
 b=eIokDgsVRHIqhgqZCgmQUHmK26tuuZd3Cuf0nVUIk1BpytjrOWyg1p8qTryYo4roLH
 PHTo0OLZWngeOuJmhi2Nlg7ymlB2C7KI4E4beWS7Wd0LORN3+ScBu547s/7hBNgtxWfG
 ShnjY8MJN+oQzW8VFEHQSQi/ocgNnVnULEHVzAreo0jmzAyBYbouQP8bgwDLJLXnoSNX
 93fZSXIRyBe0NYbtsSsag0+Ba6R0PzYzNjqI1Ue0vkF6yaH7tD4PDBJqEMo2FnLZHxO+
 ktcyRvZtHnx83fzEjdDVf7LHNDM+atyiJJsHI/kvaj4AlMDJJwrlbHl5QlNhyb0cq4Zx
 PfVw==
X-Forwarded-Encrypted: i=1;
 AL+hErGKBO17chKe0MrF4SyX358BIrmldgLtWPC7KkRBl6NA+2edkVk6JP89t2d9AWaTy/goPn1ni5gfTls=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/oLC5XF9hyaVKGSbH3ZMcJUc8VlhvRX7Fyrl0GUXSYObmb2MDh
 yFhG1H1j9L6Zc+wns2AzwGYT4yFVRu4E5YyUmuESrcFS8/U+NNMxTC5sCa99iHwtFx1/CBekz1F
 SCCHMm/Ho5yiVRFpjExlxImTi9E0gYou4qjtDUuU/Dghz7I1J4TblrXklPEytgInT9zZQL6U=
X-Gm-Gg: AZFdTZekOVb5jEpJ2+aZlkrg+y+et3jMsBGvtXrT1vM26P3zY2nMJ7XLFUwx0sm1+J0
 IMU203Mi/bT+U/iu0pbpiCkgenLWKUaa4jI43BIIqNGmHulPnzsyb85r8aJ4ol+uljs8d9lgmal
 OIyWhNBPEUtHlEPbmJ44zC0sFR25G06mM0aGECisQkrfcXnyTp2EdiaI9e49GZl4/uHG5UmuGnH
 /772ZWTsRXYr7wTJLvQlQGy84l8t8IaovKta49gPuThd4VxBE4yvXVg36KJaJ2hXMll82Y1ALQ9
 H68pu9kybEHtIXUOTi4+OiumPIGk6TOrEG/UjC8OB2a/H5pnusz3c/JTwEa5XrttvNmYzkemmhi
 mTyLlcQBaFU0omSDNjunsxroVG7VfqPY/dvqGTeJsdho3lLICjNyvQW4w+h2IgCZiOlvXFOSfAq
 StVP9fpSm1AUpgOsQkjFYJ1Pvl2r8Nqlkm3Zxw/0/qf5Nk2rP92ceXgx+gnGp4mA==
X-Received: by 2002:a05:622a:1b8d:b0:534:8eb0:3158 with SMTP id
 d75a77b69052e-55eab4d1ecemr39004381cf.5.1797117498320; 
 Sat, 12 Dec 2026 15:18:18 -0800 (PST)
X-Received: by 2002:a05:622a:1b8d:b0:534:8eb0:3158 with SMTP id
 d75a77b69052e-55eab4d1ecemr39004001cf.5.1797117497879; 
 Sat, 12 Dec 2026 15:18:17 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 15:18:14 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Jassi Brar <jassisinghbrar@gmail.com>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Krishna Manikandan <quic_mkrishn@quicinc.com>,
 Mathieu Poirier <mathieu.poirier@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Kees Cook <kees@kernel.org>,
 Tony Luck <tony.luck@intel.com>,
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>,
 Muzaffer Kadir <muzafferkadir@mainlining.org>
Cc: David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v9 0/8] Add Initial Support For MSM8952,
 Add General Mobile Shamrock
Date: Sun, 13 Dec 2026 01:17:40 +0200
Message-ID: <179711279315.3092400.272934749394255256.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXzhUmpdHTDmO2
 cGggM+sfmEOhoc5LBSO2WBtDTFsCY9MQpshgQUoSTvIPLpna+AUGE8Lw6Hehvpeh2FnpNh6UQSY
 mupkNPkdSAmb+qqNfCLcQe4PADbJjuiYDKCUxMOu5A5wKKVYZWPRt6uSKjX7G0iSfpL/KGRvucx
 Sndy0HtUaWGSSNPaarJiwAJja4XQJq9RG9+sjHUo6WWsMIJBTH+FIKU3+z94azWSCRjcrtvv1Tm
 2/hzvTkKPvDYzFplf1I0MRpIQQ1kfUm9EzCjxTKEja2kHFsDmEWRRjXN2jsAm/jpBYO8NW3Ado/
 VTXpFoSW9oT9GuM8rZPtlW2atGGarHza8V1ghTKs3ne1WfecNaVr08AoVwBygkHRZ9Cu0pHBvFo
 m/xWWNHrXQsutSoDWg3LA4k2TahBOcn1s2w1BPisClBVyww653DEDSIAf0QHknqd3z+kNtnHlHM
 z+pjXdVuL/rG7rDiOZQ==
X-Proofpoint-GUID: F1j96WSUGB2oeEbZfENYchpAiUewYc_F
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX0YEwOQi/yeyB
 zyv6AKMTGTPZhOAg6kZ2CJ78evHfhCCVCx3pwNCMpscWDqmYsj5WYVDA9G1whQGKUTml9HHsv5O
 SNRiDFgseCspcmzq3xIIdQS1XTOouCw=
X-Proofpoint-ORIG-GUID: F1j96WSUGB2oeEbZfENYchpAiUewYc_F
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1dd63a cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=e5mUnYsNAAAA:8
 a=wl9-AYqYUya4xyHZhrgA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120092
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 22:43:42 +0300, Muzaffer Kadir wrote:
> MSM8952 is a SoC with 8 core cpu and Adreno 405 gpu.
> 
> Ported without uart connection. ramoops and usb
> mainly used to debug.
> USB is not enabled in this series because it
> depends on the not yet upstreamed (and not developed by me)
> pmi8950_smbcharger.
> 
> [...]

Applied to msm-next, thanks!

[5/8] dt-bindings: display: msm: dsi-controller-main: Add MSM8952 compatible
      https://gitlab.freedesktop.org/lumag/msm/-/commit/203c14dbcfc1

Best regards,
-- 
With best wishes
Dmitry


