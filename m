Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D13606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 00:06:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UKyYxW4N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bRLbpulL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0225710E1DF;
	Mon, 21 Dec 2026 00:06:36 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4DD2510E1DF
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 00:06:24 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BKLDaE93603798
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 00:06:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=a2BJaPYRT2s9TEr7hMywJXm1
 kr+W/Y4VjCKpa/guzQg=; b=UKyYxW4N5btyL/nlOso23LC450djxjvPnLNWFrTm
 wUB9bhsimEhrCLN6/Hm6zrzkAZhlmk3VW/rGp9eL6l4WAIgOPFk0bxfLELY12bgo
 cBZQjsCWzY+Ssq9fAbIEqU9tbo3Nrc9dfATnMO8hIihSQwwg85rYYjDY2Hyn114a
 4X9ckJQRyyk/HApqIEEgAq6FSMI+nkMypWAQIKiImvXPLoHNZzGkU5inx26dTmSR
 PflYuJ1u2nzmboY67kHmiFPUFQoNTlQuCdXM7zZEFCopDAKF9Ngw0fRI9ImHYkNU
 jUNuXERLrfVX9Vpj1peG93VoGMUPq3LyRvPrYpWkt/DJFw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79uvew-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 00:06:23 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-95370f75f10so135062585a.3
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 16:06:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797811582; x=1798416382;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=a2BJaPYRT2s9TEr7hMywJXm1kr+W/Y4VjCKpa/guzQg=;
 b=bRLbpulL7RL4ppwTaLhBQzgr1zYgtO1L+ByxZELmCB/AEjY/no5CDkG6pYVsDTrJXS
 ciQVgIzWVuyw5fs1vSAlEgUnRL9XuFnJW+RNqIoySfLVhBQAZCGqdOPBAZFeG6DGbEXI
 6G4KActCe+wEFxsQ6LhxTJDlW2FZS65s5Ddtl5t+2+RkO6sPV8qtHhyszmRTeycKffDB
 RcWNB1fRFbMwV03+9qjSAr0MMheBM9IMOcTJzLEANPnRJttrC3D+VyndyRg+fbMRUq78
 BuoqKL/omO5L5flQVOtDPlyVXA0tfaH1apvVtPb5TkuleTYpbOsJhsK5eaHefXV66+R0
 omyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797811582; x=1798416382;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=a2BJaPYRT2s9TEr7hMywJXm1kr+W/Y4VjCKpa/guzQg=;
 b=ZlE5AF8YhX/NEto0NUG3IiUamv5IcKdAPK0Khf4k8tROgAUoIFBDFjpUQAUr7fWU9F
 TT5w6Dn4New+bMRNKFiwxEc1vGbC3/QsvAGIspHIgUf5zDtggYXFW02HLkGOp7zSmCKG
 lxyCH/hGMwH3QJ+NDVEP/IixggKV/sDXKtkFsegV5OvykdnbUUVA2kdYLjqDAxYfob/p
 P7jZEYbko1n5AuZHPTuFNxJJOApamEY6U3qW5NYup2SIDLdchoEAL+5BpsG8UWf8NnLM
 JclqYNop6anssF5sOzV8dklXuFcL1LfeK0d4Lm1e4T+z6bv4Jd2i59Xrh8RsWk+6ENff
 y3Nw==
X-Forwarded-Encrypted: i=1;
 AL+hErG9N834UxNtMNF+t/yYw7xTTv2fnC7nh0Z3dJdCEOmHUr/GBojilaMly8CLfI0RETvh7JtJnoYFzYE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFxDH6hGvHKhNSF0g1mSbTmERckuSD3n6sGzwHqm91HRDvsOEke
 oBfSl9dkymN/rAwEn7vepCLnCrcvs6xNexhu8LxwWxoInoDLs91/kAc4CZbOWZ26k249IR+jqN4
 OVvDxVgxbm87eDlpLS6ywgUm+75G/0FgnvRv/2pgBQxa7RkuweCkRghoCXRjKKC4cB24k71g=
X-Gm-Gg: AZFdTZfcMmSw7Bb8tc4TbjqN0cjXyv4UIaGx7TMlgGBq+XkHwtyeUJuQjEkL0p5552K
 9r8EvYC8rpELX/V9yvnYUiN37xNIN3bD1tRLtogj+N7FTJIcPULX9YIRUHwXNJif2KLIHVMmJKl
 /A65fngXkLdOyf8Nc6onindz23zvGRJnZqkPDCDeWxVuoJy+Jck5j7hZXxXhslvGPD5iyD0Nd5I
 Vylk9KRk1/BDEfgguv9IqlMU9dWzf/RdX6QgVo3Vc5X1Rkba6csYOhuozCh8z0U34whsOXPgj6p
 jbYNxOcvwejFIf4knkxXNcdFH4easR2PEogyq2ChBU71tm/ABPdYh655OZ21zsDkSzEfjBAaTVc
 Fg/vOeVfeH29NYEv7sRoRfB0GBIweoKMQ6d7lPOoV1lWlaBJPff2FTPtLM6ljlIURKquBYcluIN
 7p3h/Z9dFsk/RYniq0w5rrb4zo/R+Dh99IP0+V3UClfsvKZupRUyv6tq/Wu/Ju88FqOdsw8G/c
X-Received: by 2002:a05:620a:4002:b0:93f:3120:6c82 with SMTP id
 af79cd13be357-951de57ebd9mr917166985a.78.1797811582295; 
 Sun, 20 Dec 2026 16:06:22 -0800 (PST)
X-Received: by 2002:a05:620a:4002:b0:93f:3120:6c82 with SMTP id
 af79cd13be357-951de57ebd9mr917162385a.78.1797811581692; 
 Sun, 20 Dec 2026 16:06:21 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3be4b65e941sm15398261fa.23.2026.12.20.16.06.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 16:06:20 -0800 (PST)
Date: Mon, 21 Dec 2026 02:06:18 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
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
 Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
 Oleksij Rempel <o.rempel@pengutronix.de>,
 Jon Hunter <jonathanh@nvidia.com>,
 Romain Gantois <romain.gantois@bootlin.com>,
 Robert Marko <robimarko@gmail.com>,
 Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
 Yassine Oudjana <y.oudjana@protonmail.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org,
 Krzysztof Kozlowski <krzk@kernel.org>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Subject: Re: [PATCH v16 00/70] Qualcomm CPR3/CPR4/CPRh support for MSM8996,
 MSM8998 and SDM630/660
Message-ID: <4nopnh44tqeb4s54vmlfsghm5omzldxc24snswqdywqvq6bnop@66rvxpm6u7ho>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <414f2a1d-e443-4b10-bee6-24e6305eb17c@sirena.org.uk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <414f2a1d-e443-4b10-bee6-24e6305eb17c@sirena.org.uk>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAwMCBTYWx0ZWRfX59ngEGBwUxvA
 ikJXRCWksqBFe3+S9V+Qf96hXoGCfmcIjegAcuwSVnZCN3X5o+j+q9rnFwcYqMyzNxh5jUZXpQg
 j/Ux2iEA0jDEey5w5KNU4gMvCQZiqc0=
X-Proofpoint-GUID: jy7_sNvuqPMmrY63FutOWUE1I2vjL_TV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAwMCBTYWx0ZWRfXxOuS9adg9Xnq
 tVaaLjOYHspl8gM1R1VmvfL/dCFLIEPqkXnrxJWtfLHJOfHvNioxAom8S/JjwdnIC60WUbUFWde
 kaeYIKRgyUWZZHeHtz9n53DKR4PNcoqOdMHcTrpgcKUZ6eyfqx0WcTOz2olDOe+EE8++seBiXVj
 JBhXVuW9+ungZoVn0O24kFqRw8/ITefhBEZXB298uwBRkkMLiFUTd0+mkkjV0Jqe0aq+xBLh7/B
 in74DscjSomtVVDLOx2MkwGGg/h/CLSelwKBuav9/9QAlVH1+zbKmXrUPbwvaqoQRTWeWd5MJ7v
 T3OfSNcGoHeFPUsJfkemV4gOBfzCVzYff5/68svVUZ0p/uQG43Pu8m9cUQE0rxZgRA4+iu7tF9U
 j0BAhv9R7JY3vl7/ra3/ibSiUzw7qjAtSY25pNxhrWPFiEOZvRExApsNC/0WiDOtH4TmZlhQtX/
 vcWBAuONWe1Lf5mdJsQ==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b286d7f cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=_9tNHBskTWTUD-rCyrkA:9
 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: jy7_sNvuqPMmrY63FutOWUE1I2vjL_TV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 12:42:56PM +0000, Mark Brown wrote:
> On Sat, Dec 19, 2026 at 01:11:26AM +0200, Dmitry Baryshkov via B4 Relay wrote:
> > The CPU and GPU rails of MSM8996, MSM8998 and SDM630/660 are factory
> > characterised, but upstream ignores those fuses. The rails run at
> > board-fixed voltages chosen to be safe for the worst part, or, on
> > MSM8998 and SDM630/660, the CPUs never leave the frequency the
> > bootloader left, because nothing programs the OSM and the CPRh it
> 
> You sent another v16 about 10 minutes before this one?

My machine crashed while sending and I didn't notice that the first part
went to the list. SOrry for the double-spamming.

-- 
With best wishes
Dmitry
