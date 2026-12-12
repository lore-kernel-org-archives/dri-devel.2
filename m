Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E30606A31D
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ci0687GQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RJtY/pex
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B61510F159;
	Sat, 12 Dec 2026 23:19:31 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 90B2310F136
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:21 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCIaPe8864532
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 /2u4sDqby8zkFKcz8RcEyIoruUw7RwJua8qiJt241OY=; b=Ci0687GQmOzBEkAG
 ce9QdCDphjtEJ36X9YK9UHBlHRHTCIAEa6VpOQr6WZxtj9w+mLNeEhg+NKl9HBdW
 edkgci1HUiVQXMa6/obnMfDDW9WEh0eWsMJ99c0HP1a4L/vKi723wd3MHPVOCSzM
 2n1xtky+WELhCAOWvBUj15i5Kuh10NOrumVxv6ZH/TY3O0c/XIk4grVWR9odpMgH
 E0e9caGtYEmw6tjnIxurINi7vqUET/EKKAPx3+Ksi3s9ebZJkjU4SESi8SCMQkzw
 B9dAOmUcfvEL6QIsY8FxYgM0huTLGQiPWkN7bmx5k15kPMsvvXPKhbXn/dfr10WW
 zgJsNg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykv9md0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:21 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55d7544d113so44686291cf.1
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 15:18:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797117500; x=1797722300;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=/2u4sDqby8zkFKcz8RcEyIoruUw7RwJua8qiJt241OY=;
 b=RJtY/pex61DlTm2dZWm4iaFAacP1e4wIWSre7VxC26rOeQ9nKxg0tAasNFOFg7mtYa
 e9ONlJRqccp5jLsyJ9UGDCTmUBaLJCuxD1x/xxAAzYzUP8kj5t0wZptYRfvuf35kM0Al
 Lz18+vq8gOw/mguyVs3GkqZOwxo+nksOhedd0u9JWTqhaX77GxhKxiT2s2OKIDXXwMqJ
 4T3yJwGn9LDQG29UpLX5ovleSG8eMoyr1Bc0ecT2LVcseGTocEktnwVco+k/DHjnvYic
 hEJu/gziZkGmVF4dQmt5lmZbaosN57DsM+qx5qAnzntE2NPTGEduxAfNb3SxWB8MFOlU
 xm9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797117500; x=1797722300;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/2u4sDqby8zkFKcz8RcEyIoruUw7RwJua8qiJt241OY=;
 b=OB18WCKNqa7Evs71MIaJsKFIlHqGGLvZhSeRabLC0TSw1TigR9tirgP0NPU1bVH4rM
 cWD02T04oC0Xbq2NfHde4gIRX4FsQ64P+7TTPfBNULpdG5sfZ3CcY29ZlJiJASMuQmew
 LMX2k+My+D18dZEvWvMdIMPzPkHYbmgbNbu1i4PjZZ68wiTMl06WNEC8L/IOn7LIHDGx
 2MQH/Vtf8gPrHsLaz6j1E5u8smBhE/UhfzV5t4+1SKBwC5hxVXlOI6jmfIVqUxzeAoG1
 DdFLnswnLIXGnmaH4xpBZoKX2mP/JMme4TxsZTnRSAcuC+F9V/0kXNT5ZuKaxSCOLoIk
 ZD1w==
X-Forwarded-Encrypted: i=1;
 AL+hErEgIc0OtC49puXEbHRw5HfA1vavv5qrP9y/DklVIZpBepJT6byF3EuuDwgj6PPHVtl+xyigi8r4Jtw=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z86ry6O0vQlp5MZS7Iv2RqSg70DR4/NZbSDQ4xwfSgqGK20uA3+
 fkDVYG494daOBeAhQJS6+iyPGTq8bw08gHLbcbG8w2THnBjctCXFH7iYkLSm2rFRLA5Jj9KH6Hq
 EkIylLnmSebGaHjLoxDTzYT39+ZRXxHQ2vioXoPVWiXp4RgK3RkkuReGvyTH1AFbDh1a1JZE=
X-Gm-Gg: AZFdTZcyWn4HnucCrlGHFmD5dd9Fkbi5fSwrDZTTdfe09I3ffr/Clb79DifOCzYIaY5
 GlW2aajGkxM+juAmU6snY9lEFFWZHAhydtEnND9QtL+EJfNeQZKjm4nF6EK0DNaiX+sE4xYIHfH
 5/WWt/D8zyupEI+1ljHYV0PB9W5qX5QyRntpS5xEF0ZmQBKI63kcl6pqswa9JmsKARZnLZcJa7v
 mcFgBBPyArPXO4UaiUcO/HQcTxC4gsmwUvozgt959hHUUCAF66f5lFcqnE0rG6T4YaeWy3B0mXv
 8yN3/HC9aE2EvlGBQuGAULM+O6YjaYukt3ezQ6B40nVvyvtpfZ6WEizOyqsbaM58D8ti7n1x8+7
 9ZHH5g6F7RB8KkRwr7wuJZ+3eWtfLpUsx4eq9X4lMFeJ40N3V0yXmusYnYb6rN+z8OPgXyvlUpL
 oOu3VhnmgKIwWP0flJWOhmXOPd/znntOKdLny/oT6wNvNIUb0yvWGEuSxTL18fyg==
X-Received: by 2002:a05:622a:191e:b0:55d:81ee:539 with SMTP id
 d75a77b69052e-55eab4ce71cmr36151861cf.10.1797117499936; 
 Sat, 12 Dec 2026 15:18:19 -0800 (PST)
X-Received: by 2002:a05:622a:191e:b0:55d:81ee:539 with SMTP id
 d75a77b69052e-55eab4ce71cmr36151461cf.10.1797117499512; 
 Sat, 12 Dec 2026 15:18:19 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 15:18:18 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Krishna Manikandan <quic_mkrishn@quicinc.com>,
 Kuogee Hsieh <quic_khsieh@quicinc.com>, Ishu Brar <patches@brar.si>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v3 0/6] drm/msm/dpu: Add SM7250 display support
Date: Sun, 13 Dec 2026 01:17:41 +0200
Message-ID: <179711279298.3092400.8110778865130649021.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261113-dpu-sm7250-v3-0-30bdec59d204@brar.si>
References: <20261113-dpu-sm7250-v3-0-30bdec59d204@brar.si>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX8uD+K7lQb6Ad
 G9seNXDF35X81hg4jG93WEEMDZ4PTUldYHkuJE9pAS28clza34Nhc5HZXuyN/lYuWLVoIdIh9BY
 5hnWPclNpfSSB6/aJM5THZOQab3in5U=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1dd63d cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=e5mUnYsNAAAA:8 a=hgfVktfFyIJXnftP15UA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: M1y7lxIXSCcv_Gl657P-SiWQoIeWnJ6-
X-Proofpoint-GUID: M1y7lxIXSCcv_Gl657P-SiWQoIeWnJ6-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX0bQiOXrKF1jM
 t6VXbgH7vBqNferfMi0sNtagu53tWY0ojk8/r0ctJsOrcSEHgGh/1qnHj4tOXUYLoDGGlOrIN0r
 NcmO1swXb4QD4aVhxTpUPC4R8Z06mldZUrbEDSyM207XKSGP8gtMUxxyDdqvvNTRclHH+ZsjGQ3
 3PqtZOFEpjADCJVzh+yqvLjbQLWoNfAhAKlP90ECU1CgUe/2BO9QrAmyHjr5hxaKWQaINe3ESVe
 CFIyVLxughEHj4uBGV9EoNu1H5eOZgQm8Q9qO02D/LpoDxNl0nwLVhP6nZZJjtxwA+s2tsB8q4W
 sSA1taDMW0vPvDUEVpqMRrXlflYuPjqerm++6pIDcnJuwMtO7zb4CcJlmWmu+qWMr4qZKMPVjPA
 v6eYmX0VKWF5cuvf331l/XQ1D5QkLYtonkhmEU/9XZ4cmy+wGtaN3f4JMagKTe11AKvQvCOMnOl
 tHzDxRn40wg2JtH9ptg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 13 Nov 2026 11:26:33 +0530, Ishu Brar wrote:
> Add display support for the SM7250 (Snapdragon 765/765G/768G), which
> has a DPU 6.1. The DPU node matches the SM8150/SM8250 schema, so only
> its compatible is added there; the MDSS gets its own binding, modeled
> on the SM8250 one.
> 
> The MDSS driver needs the SM7250 UBWC entry, already applied to the
> Qualcomm tree:
> https://lore.kernel.org/all/20261027-ubwc-sm7250-v1-1-e766b1e264cf@brar.si/
> 
> [...]

Applied to msm-next, thanks!

[1/6] dt-bindings: display/msm: dsi-controller-main: Add SM7250
      https://gitlab.freedesktop.org/lumag/msm/-/commit/f298dba432b5
[2/6] dt-bindings: display/msm: dpu: Document SM7250
      https://gitlab.freedesktop.org/lumag/msm/-/commit/4597d9ee5f01
[3/6] dt-bindings: display/msm: dp-controller: Add SM7250
      https://gitlab.freedesktop.org/lumag/msm/-/commit/29ddd60cc739
[4/6] dt-bindings: display/msm: Add SM7250 MDSS
      https://gitlab.freedesktop.org/lumag/msm/-/commit/9cfb8f8f5622
[5/6] drm/msm/dpu: Add SM7250 support
      https://gitlab.freedesktop.org/lumag/msm/-/commit/648a1df608d9
[6/6] drm/msm: mdss: Add SM7250 support
      https://gitlab.freedesktop.org/lumag/msm/-/commit/2f2a52f85f0b

Best regards,
-- 
With best wishes
Dmitry


