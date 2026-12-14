Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 446E5606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:37:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hE+SfB8b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g4BlCqUh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9AD7710E7D9;
	Mon, 14 Dec 2026 13:37:27 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D137310E7D9
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:37:16 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEBHLEU3927305
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:37:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 vSWuwKWym5GLmk43Pu5+x+mP4trHf1e3/nZIzBsh2sU=; b=hE+SfB8baXr6/HD4
 gfP56Ftv4LcDOKqyJjUmkQy7+vqlgHwfQchss0fzsubdYaZmY9A3zTDUfvBFVQo0
 bhjE04I/16XfyRZ2zukoMejhfmxqZZ1R4xDL/m+Pq5pxz8/6bfYZUrWAyC0LeHCR
 nfAq2XQF3bI4sb12f5DDt7U5dWVJwCgCB2JzMLBF/43gjaFrP0qRYANY7lD0Fnkl
 16ijblBdg6faxv2yK3Ps9MFB8ypOSi0jnal0+inIo+q0Oczjgsc5t2bV+xjB++YR
 7eW+UOPzfGJYqNTMjn5d4/dEF9iibAyBzQK3aUq1ck5XnwkbJ05PrhzTozrCRvyl
 a3+2/Q==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com
 [209.85.221.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcgp6v-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:37:16 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id
 71dfb90a1353d-5c97957d83bso73371e0c.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 05:37:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797255435; x=1797860235;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=vSWuwKWym5GLmk43Pu5+x+mP4trHf1e3/nZIzBsh2sU=;
 b=g4BlCqUh8RKOH+ssUHQcifzH6UdPhjwkP8qGLOv6yCzorD2cBaXOeKyseXn5bdbGQN
 e8s9b8bqM9cclyjELnDPKb7/O5QDMik4unAB2pCdurOIrOJEpJTR9kJ7QVjfelm3OWHq
 L7gU4l/aELzRjKzLAry7eXw6yJx71aDjZfpB+zMU1e5H20+Yur7vQk2ERe7YrJY+H+wu
 ax28FC8FaHN+WLxJ7/o/aAVU0KmrmAsNMF+dY894tbQEKKaCRp1C2MFaTDgTvbtC3cJ6
 p3kBkI1Z00fdPpyxENK7mSAt4bNNgxVoRxRh9W756TY1maaa5Fq9fY4SNBVJWYtvJv29
 AVfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797255435; x=1797860235;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vSWuwKWym5GLmk43Pu5+x+mP4trHf1e3/nZIzBsh2sU=;
 b=24hKy/2UTAvt+B2BfjuwZHkWa8gfgouiVenAjo3YYH3HYGWO3FYJbba1tVoANXHeBl
 P52+8p5Y7UAjwE660/zq6C1j6ELKBqGNfiGzxGIbO+c/64svqhSLmKFcqh+LmeQlajak
 aTXKRwQkje4RRnftmmnaKtxcpGIW/VldFRGu5K5HX7P1Zt8P0AMF4ZTd30ZV/4d/OyaA
 YxAShXvMJrzffigjkSU/sQwIMU+5NUKgpJS5m9/+uVZfGKMWVYNcWScBdGQxPAX6iIIL
 pypGZhNSofY6cGnCG5bj7YOw6AK3Aw6Jf1jjExwpfGNxznSHYwongTpcm5sPc3VTPnkX
 Y0Sw==
X-Forwarded-Encrypted: i=1;
 AL+hErFu0U+Jk78EAblDq/hd0Y3D918syGK/CxtObbXyfVXUVVj51AfBxGyKQGgqYvsG++x8k0l/+vxN+/8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFetVAbZEyQYwvigOqqP3L/e5bst6Tma/bAojMhbIlQYfsdVwDb
 3ulzqPOW4/zPDv2aiZVYgdWWQ+9g2SyhtsXdYIq0IgP8IcUbVZZ5TsW62KtgRUCPonIr0G7y3on
 vhZ/FqFxXp7AqNVamqAJzcRTbbpS6kBHEa/nKtsdZwzWLopevUHWK6bUk/pr7W957nGkhSNs=
X-Gm-Gg: AZFdTZd+rKMj/J1bKzKz1IZwe3+pEACqXIt29M12F5wQq4sfkuPlYPdqAWSSZqcYunk
 TdUnRyHwk/Chc/GKRTZc9Q1lN2HH/8xuZ8hTQ3XIzz8tzSJCVDg7P5N57dyDhRhZrA0gqgti4BG
 5+srOll0KXnY0zTQjrtBfVYCNdeHjqz9xyaDuCykX+ItG0+kuIdpFohGvrPMgy+/Vxbger95CXq
 0IXBespPUgXmTPFLrfOE+gLALpEeLhSgsmqsXIcWtfsthErJpGOK68Rjsn7Z2PKcfUJKO6jKMWZ
 M0HVa5xCQwOTug7ZNAkeL6nZ8bRM2jGgiDo1jiU9QL7lAG//QbZNNk9e66gZFyVUg6nbC2Rcwvy
 oRSma6/5egaERoVtHARRbxJACIQDZWA+gbfPCBzmJadtSIE7ZN0vS1ekjx4JHF5lBgo+YsP0=
X-Received: by 2002:a05:6123:420c:20b0:5f0:3fbb:a905 with SMTP id
 71dfb90a1353d-5f17ca23126mr2538194e0c.3.1797255435298; 
 Mon, 14 Dec 2026 05:37:15 -0800 (PST)
X-Received: by 2002:a05:6123:420c:20b0:5f0:3fbb:a905 with SMTP id
 71dfb90a1353d-5f17ca23126mr2538176e0c.3.1797255434860; 
 Mon, 14 Dec 2026 05:37:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56017f82c4sm175988466b.64.2026.12.14.05.37.11
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 05:37:14 -0800 (PST)
Message-ID: <f3aed7aa-57bb-4f54-a795-3e877782fd3c@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:37:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/8] drm/msm/hdmi: Split PHY init from power up
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-phy@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-3-844fad3d958d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-3-844fad3d958d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: GBiEA0mjBv1NaBCftVhMrPsVYkcpUTRN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX5u6jG7cdIWpP
 X5K/fSdpXbxOTZe0y3HVrr0hgdZhNQMAnJ7yKnIFM1Qb5Uc5kR7oFcdR+9evWzZhWgp6TTKtn9Y
 XRgpleAauztpufCYlz86QH3LR7qRIPNMsE/1jrSv5u4ik99xComkka/TddXFf7T+5xYLVIbG4kY
 DAhw/V22dIvz5M6H0PRwO8a2tWMwZTeqfA6nAe/ADmvnGuKdL2GjJw11pq4bh3Dn9ADHcx0zt1p
 P1NTm4epu5U9kDk4xXFF5GRsvZij/ZZWO0NX0dDBijNjBd6XmNiF14887+H395mnmR5qMnykBYh
 pc8Tmqm/UwUzv7IXwdRkqAPMFbbV15YMfe6qnbCSsnPir8Kx/eyuyfa7b7iSqmFecmSYx/keNV7
 /tT3xzE6ov3U2sl65KRGnl1SkmgvWe+nbMklZ982USFQrHmRx/AmQppON4rtapcb+c+ifcI3p/Y
 PcWqcqo69uDAdDL0JEg==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b1ff10c cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=31mwnNr-BUbX82TZ-F4A:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-ORIG-GUID: GBiEA0mjBv1NaBCftVhMrPsVYkcpUTRN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfXwzbf4JWSdBE3
 jadjOuOORKHZgP92d+p0/VrXtwrLX05fLsZw+Ke6s/9lgNXLOqhrm+wOxKEhz223hjrc3px5yGN
 nfngnHNFFlJmAlz8KgV3w0MlTuUOHpI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140053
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

On 12/7/26 6:00 AM, Krzysztof Kozlowski wrote:
> Future Eliza SoC HDMI PHY and HDMI block require certain clock
> operations, like reparenting pixclok to HDMI PHY PLL, once PHY is
> initialized.  Similarly to what is happening on Qualcomm MSM DSI blocks
> since SM8750.
> 
> Rework and split the HDMI msm_hdmi_power_on() into smaller steps:
> 
> 1. Leave untouched logic related to runtime PM (power on the domain).
>    This is done only once, guarded by "if (hdmi->power_on) {" condition,
> 
> 2. During every msm_hdmi_bridge_atomic_pre_enable(), initialize the HDMI
>    PHY with new msm_hdmi_phy_init() as it was previously powered down.
>    Currently no-op for all the PHYs,
> 
> 3. Similarly, for every enable prepare and set rate of HDMI pixclock
>    (extp_clk).  This will also reparent the pixclock to HDMI PHY PLL
>    later and should happen after the HDMI PHY is initialized (point 2
>    above).
> 
> Commit should have no practical impact on existing devices.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---

My LLM suggests the following diff to fix the unbalanced clk
disable after a failed enable:

--- a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
@@ static void msm_hdmi_bridge_atomic_post_disable(struct drm_bridge *bridge,
 	msm_hdmi_set_mode(hdmi, hdmi->hpd_enabled);
 
-	msm_hdmi_phy_powerdown(phy);
-	msm_hdmi_clk_unprepare(bridge);
-	msm_hdmi_phy_deinit(phy);
-
 	if (hdmi->power_on) {
 		hdmi->power_on = false;
+		msm_hdmi_phy_powerdown(phy);
+		msm_hdmi_clk_unprepare(bridge);
+		msm_hdmi_phy_deinit(phy);
+
 		if (hdmi->connector->display_info.is_hdmi)
 			msm_hdmi_audio_update(hdmi);
 		power_off(bridge);

Konrad
