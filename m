Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA6A7606A31D
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oGBfljWo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WGqubkNk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 19E4310F11C;
	Sat, 12 Dec 2026 23:18:16 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E17B510F11C
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:02 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCIbBnS3863792
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 OE/wckYu8hvO1RT1l1TDMy9Yp/cm3tBe0/oADyoMI8k=; b=oGBfljWojLC2ScO5
 JSF5mFUJtDV1S2DuYwnXkLZ8q+oftCHCGt71Mi4m8DB5eI0VKvFDzkWbuuUuytpp
 fNimjyti2Dxyl9X8ag0UYdsEO918bGrzooKOrngJ2/ICTO4JZTwIatkGxp9J6X0z
 ytHEmPEK2g9tyAmN32821cjKoRvDMIpc4HEpvXadDKp2RLtKDFVmnxcZr99kMkco
 isYMvfy1gj8hTL6O/16s+cvO5GZ3L9gy/sU7R/w3TdJw64wzjGC/PjJVUo616jur
 qx+Ks0XM0KkZsJ2YEgxYM+EWsPIWNjqBiAsV1S24uU6i0C5m7tkHLyCX2Z0KbWFw
 gMVTZA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygd9kfp-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:01 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55d7544d113so44683331cf.1
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 15:18:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797117481; x=1797722281;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OE/wckYu8hvO1RT1l1TDMy9Yp/cm3tBe0/oADyoMI8k=;
 b=WGqubkNkICqeJQTB/B3H9X7CISCZAqmYQV896pGF3RcvcG/K+N1bg6B/syFaW3DrWw
 fli4LpQEaVHzWr3pjV/FN2o/J4Ki/toVo3v6Y4zMNEgK5/lEdydlDCXAI3qVlnbORpnl
 3Jt9QFPELl/unxbH0dglemf8e3EwdK/gTANP1Hq0i6B8qDmMHAsFZTeqWSQrjci1Rp9E
 2RoSBVuZaZwD8R9rl3306mQPZchzHdRc+Ot452/ks5igZ2BlUGQzTtWgX8x0lDEF2BU2
 za2bdk4PWRJF/UUDUMbsf8XwLNrossm6O1oXGRiKplva/v0j+vQsLmaqj+vJLBLO7bAi
 9z3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797117481; x=1797722281;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OE/wckYu8hvO1RT1l1TDMy9Yp/cm3tBe0/oADyoMI8k=;
 b=FFZoizOw1FnN1BiasoJUiX8VyKULh58J2qDbJNWXsur9eNT+EhflixWgvZd4OFwc0c
 NNlNVNFJCW0ZHIJ8UfimN2aAlF8+nd400La91Hm/eqs+rynrkJLMyeQd0krlnzanmi2Q
 W1C4WivfOuKdiUrNBq7//i1mNzKSefyA1ocapsL7cue3jQ6ybWRlUXmvrDAH7bvAJOXU
 fI10aEt5AE7y6n1Z5CvLDw+YYVi3hOR1G+MDHHFw9fGGiUlRmM3Rt8TxwhlbUsCaJaZy
 Cy4VIASATD4mHz8cNVWwksmt2JdAggdCxNoEmrAOP85/C+UDBulEyRkOdtrFHm4PFPgR
 fDVQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHXEWQOAry4Xk5XTTi0MpQ4gD9/uh7Bu9er64qS9PIK8mNwBkVGjbv1FvIcb7VcG082hwpJzMlvhXo=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8HVh/Wt9972K15xKIYwy/LFgNDl6Mm+UNXtkRlqgFqkPKotEaQ
 onMdxnG4GtjKFjATl6qCCJvyec99vQsZsRaDZQr21arg1E0OJV8TdKy9Msn7F4VNlKdSk/PA8DV
 61OWtQl0t5ViQsX+0+aNtZ9KXEkhmOC0lg9XzXp1KEuLKTwAX3lX0SPW6Z+865Ye8wEUj2d0=
X-Gm-Gg: AZFdTZct09Lm4xnzq26jifwacEoUVwVJ9RDcYr/F148ygWpp7GdquRgHtcbOB+MfePc
 RXOOQHFZ03fj6Z8r+UIHQ2QsGbm8cgZsCujmENXSkA1qWKJZct42Ya/yvXfVbC2QF09sZdVkBU4
 Hm/1nsWlBrtd7p5llaG3mu2El2GA4v+sOKw7uIL5Vu10Z/hjenvpcAqd+CtOk17OjZokvFynmZ7
 rj0q5n/jEO9Tq0zMrfOQc3SuF8KbkqWMUJHlcDaDstJ3DzBHB5Ymdv9Dyhgfjot6rF/IiwNpwyq
 8waWsrBltHFp4Sfe9LDZ5kaj50FP6+812yeLOPNkpGp7lsr+cxwH5br2y7nHvTxB3sTjuemrHDN
 j0o2AR09aumfg6ORQiq2utmpAvQTRCTXQUhSWkk0brezjZ5C1ZYruBXbfN+lpfRb4RDCxXnta9q
 iEq/jbRvi6ZTHKLRQAw+2rlJi8KTVUVv/UIw5ZgJcLn4q1Yrlr6CaAqbiTceMNYw==
X-Received: by 2002:a05:622a:64f:b0:535:70b5:806 with SMTP id
 d75a77b69052e-55eab5d171amr39639261cf.62.1797117481465; 
 Sat, 12 Dec 2026 15:18:01 -0800 (PST)
X-Received: by 2002:a05:622a:64f:b0:535:70b5:806 with SMTP id
 d75a77b69052e-55eab5d171amr39638811cf.62.1797117481046; 
 Sat, 12 Dec 2026 15:18:01 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 15:17:57 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH] dt-bindings: display/msm: qcom,
 sa8775p-mdss: Remove bouncing Mahadevan
Date: Sun, 13 Dec 2026 01:17:34 +0200
Message-ID: <179711279329.3092400.9643971607529594842.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261110130255.134252-2-krzysztof.kozlowski@oss.qualcomm.com>
References: <20261110130255.134252-2-krzysztof.kozlowski@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX0A7Zf/Nus37K
 PZ7LFI7AtKhbwIvKwbHLMRQH1QfLHnwZpNMQXDj6ssBBLnNfV5HBil61hll9zaVNPMX61X7NgfX
 +2ut2Tvp/lw00HOKdz8AnfeghFsSsTb+xNGt+AjZHZHLsingohfOWFgsAre+chNp+pjP9zkPJf8
 Q7IxTYMKzeR8WHMp1jBrSXRhKtVvJ25AW2R9zmbsV8z3zuBEB/QNSGMCf3gRPvuyVi+BE8grtod
 z5Huc/BUSKjgUqFEhG51I5kbyOuyfUPuuNjfe5ZYSlVksZswlpGau9tPA9hsqQDrJVRioFo+DSH
 2N3D6hWrBLYfO874mFJSZj9qELrZbuSwUsRTwvTaKsK/cViN1o2W0sZNjqSghOTK6xMEvzMnfzG
 gQZ2EGwdfeNvXRcwz2s+o8kfDdK5G+MIu3p/uO8p4olppg86eS25SRB88VyX1N9EzddpyVeIlIC
 0b95qD1yqfBGykbG11w==
X-Proofpoint-ORIG-GUID: nvEiotBXWI71FJnOXncsrCQO1ZSaF9cy
X-Proofpoint-GUID: nvEiotBXWI71FJnOXncsrCQO1ZSaF9cy
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1dd629 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=e5mUnYsNAAAA:8
 a=bW1_1zE_pmlXNi5yVFYA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX9PKFAA/JleaG
 /e7ux4nJzRI7mJ+jF7L8aSqWbTDnJyWEwhK7A9LFe6DLeXScjbGI0cKz2MC0TrnCGJazqFtKpF3
 F3M6QjEhTtu++ltMOyao/MHuldksrxA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 10 Nov 2026 14:02:56 +0100, Krzysztof Kozlowski wrote:
> Emails to Mahadevan bounce permanently (error 550), so change the
> maintainer to DRM MSM maintainers (Dmitry Baryshkov and Rob Clark).

Applied to msm-next, thanks!

[1/1] dt-bindings: display/msm: qcom,sa8775p-mdss: Remove bouncing Mahadevan
      https://gitlab.freedesktop.org/lumag/msm/-/commit/2cec38f5382a

Best regards,
-- 
With best wishes
Dmitry


