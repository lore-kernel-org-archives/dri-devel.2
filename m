Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79AA8606A321
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:18:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IL2spYeL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aOWKdWs+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CB45C1128B9;
	Wed, 16 Dec 2026 13:18:31 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D38A1128B9
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:18:20 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBb79r2935563
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:18:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Br4KY4oka969nb75tyKE0mEEbexPcYRlK7XCQUSplGY=; b=IL2spYeLX6ighzEe
 aBhQK31n/t3V7fq8zNryLUjmFTT1yqqxyiqWGLTeouslsbWylsP4zQXj4OLb2Dnn
 nVa0ZCEosRhGfT0hniXeNyLXhX4oQ/xpnn3MZSHGyrgyx1o7QvsJo2rGU8YY41/j
 e8DMfLYX35dA3ydLDD+Argy28vECYUuMkeE+opdgIJOd0ahsVxgimtp8nXyCS2YP
 P6BFB2DivpCFI6ynIachYWrPuaTPRf3d3wx/wdbGO2AoUe07pm9uf/TsSKTKaC5f
 ZWjQk+bkqEdb72HeZ/i6gU1D3Gh4LJoFuW+VKvdFGB9AmHmd7vfYggi0RZjm0WuR
 H9J1Ow==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46h1wt-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:18:19 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-92438876ce2so1466506d6.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 05:18:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797427099; x=1798031899;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Br4KY4oka969nb75tyKE0mEEbexPcYRlK7XCQUSplGY=;
 b=aOWKdWs+qsxjF+B4jXtaSPDwjrWa7xL5nBpJi45L23lhJi4OD08CB3q4L/soT6e54R
 6qCtMlGEtLRERiHDRIkWWquEbqmuVB7VCS3gUjTRaGCA5OClyf9UNDryM0121+mVEmIt
 3k5kMp47KFr4Ip41iphGUhe+4TAJbFnt8avbwywFKPQLfyYIPjX1H4z5P9tm0X+fgnU6
 ddRjWl169mBMID6dGW5AJorzLPdHc+sV2NDxMlUHw/kA3PBrNh2q4577rE0+oMbpvqRd
 WMBpU2EJHlKH1xVzSqusmscZdv+14qqsDBFJNg/D47RC+Bwz40GNq++PU+VYmNEOSkF7
 wK6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797427099; x=1798031899;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Br4KY4oka969nb75tyKE0mEEbexPcYRlK7XCQUSplGY=;
 b=2tZZpUrCZBBFfjHiW25RDGMiNj9+po1SBOeIfzPpjyBKhI2iKC9H1s9lhZVKIE/6Se
 LY144TvTlWZKFRl9ILQwyRJq8xKvKIZmWRKLt4nCCg/lxEutDsVlE9q1vjlwZAcV3sPA
 mCjJZZ9EWYqO3mdylgSK9Ls54IJvC3zZavGeVWRI9ZGBHfdekDAVok5NYtlfK5nWK9hW
 RmNdzkJsXFqFR897XVBeN/V53wa3zEFQtTwdUhOnkiaJnc+bgUe2P1d//IkJ+AK1AgpZ
 jTUCo1MXT4fkXgqfSP/RD0nXjUm6uFgUHGGnsJ6fG7anJNjtuxqGQRrB8ERFvUHgRPqT
 RBew==
X-Forwarded-Encrypted: i=1;
 AL+hErHQ87UYLriW6ioW0jZVa3KFSX0TML+YLQ634+HfsZ+COIQj7Qlh+tMgShsbZLmm90X/nQM0BH745+s=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFZ3bXGseleW0C2AfssD2IW3K9PACbe8O7Dweua2Ga8hJ4IE18v
 nU5K4qu9wTyKsaNBJRDFjtuzCJPsK3X0GkS4nU+mWw6qJcaDQB8Kh3LFj0BO/OVD/TSO90c0uNq
 ZNHnVrO+Dz4LYXyGNIMRfy9VdgE3Hy3D7sC4ENT45/CThXmk+9Zphefq870WDj+ceg4Q64hY=
X-Gm-Gg: AZFdTZcbKNpm1jvA50BAGUixhDk5cNu0L1tWnlsxRNBLcr/dpPKBDXJOomvIYoJMWir
 8hvrtELncU17uOr1CnBfvrq8asWvARVpq9x+p+OGAQrAjHWYCfwXwa0lpEgYF+l4aUBAy0hdi63
 Lk0UcYu8TIg3hCqIn1uUKuDtgOxYestLUD8edTeZ4WaA3cD+nLNRpy+AwUt1DhDl1zzf/keWTnl
 nKLKOraDvUm7Bv0h1oAAyiPX/ebWxJwUHqLb27tYwc0SMEN6pgC0nUaVpi1hNsiivTAHRSZgRx3
 SWgyQ2mX4wEHCnokp9wp6Ur2P9ud8KoMp/b0mwKZFvOQcd/qL9dxPV2qAy8GInB+rzJMzfXcuvr
 D2ySSuFz9TMqst10d8/4YynDePH5rK25b9F5XiDk1oveE5j26h3onalQWi6uiozlAYNkSqohtM8
 EqWFbcbQ==
X-Received: by 2002:a05:620a:5414:20b0:94c:8f16:c249 with SMTP id
 af79cd13be357-94d41c336d7mr404405785a.0.1797427099372; 
 Wed, 16 Dec 2026 05:18:19 -0800 (PST)
X-Received: by 2002:a05:620a:5414:20b0:94c:8f16:c249 with SMTP id
 af79cd13be357-94d41c336d7mr404400185a.0.1797427098917; 
 Wed, 16 Dec 2026 05:18:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c8064d7cbasm1859963a12.32.2026.12.16.05.18.15
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 05:18:18 -0800 (PST)
Message-ID: <ab58764b-a3f6-480c-a7cd-747e7b24a723@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:18:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 02/11] drm/msm/dp: reset cached link_info before
 reading DPCD capabilities
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Xiangxu Yin <xiangxu.yin@oss.qualcomm.com>,
 Dale Whinham <daleyo@gmail.com>, Stephen Boyd <swboyd@chromium.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
 <20261202234640.9379-3-gianfranco.mariotti94@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202234640.9379-3-gianfranco.mariotti94@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b228f9b cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=yrlwwkQUulXYprMGPzgA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-GUID: DmFEiEu4rJ-LfxhtgSaGlRKyUP-nNVMA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfXzFh393PE5VOq
 HAUttz5vwJFYptjNf3MF80k85rAAcOQZh7dITUY6Y5l0AugvFUuJfWYWf9qj7A8rYb08ce1ozpM
 a2BXAx9xXGIfui6YbaZNN14/QDn77vc=
X-Proofpoint-ORIG-GUID: DmFEiEu4rJ-LfxhtgSaGlRKyUP-nNVMA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfX8Y/twQ4pzerL
 r0OD8ExSnMQoicShv6K8Q3kBNWLjiuH0k9rQbXJZK4S0HXv0zafCWM9rEwa/2AtxnU24ISYKXft
 54GAcZxg0xD8ma7DgAdHALO7YYcG6JGckoBlQB7XYxeHXVxoerUAFNxPRVjtPG8LRu+I/96VFI1
 XFkOdtnqE1OQGk9Pf09GCOsuIg+G7sYDFW62DMRYKXCcpVpdfsK3JaajNlP5NpY4KLH/4XEPh+W
 b9YVml2oBf177HkxnBCdjn8VnB04IyJJRtBPlQFlitMGGzIuLcdNqr6A1GQlDTUB9fcIlxuOmxK
 /sOHiv4NDmWxEsb1u8uFy03iF7KgUfYjMv2VfRAAgbsXXNoClFl9IgCR0Vj8STnEUsc6d1sPIjR
 fQ8C2E2Y4vy/pV1tMJWfDUCxvWbgCptPXSDfxdNpXwNAf5nNnvFwUizgpv/W9dghr6En/vYXCXF
 vdI7L3c4CI3AcerW/9w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160052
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

On 12/3/26 12:46 AM, Gianfranco Mariotti wrote:
> Commit ed100aa239be ("drm/msm/dp: Enable support for eDP v1.4+ link
> rates table") guarded the drm_dp_max_link_rate() fallback in
> msm_dp_panel_read_dpcd() behind if (!link_info->rate) so eDP v1.4+
> SUPPORTED_LINK_RATES entries take precedence when present.
> 
> However, link_info is not cleared across hotplug cycles. Once a monitor
> has been connected and link_info->rate is non-zero, unplugging it and
> connecting a different DisplayPort sink skips the fallback and reuses
> stale rate, use_rate_set, and capability flags from the previous sink.
> 
> Zero out link_info before parsing DPCD capabilities.
> 
> Fixes: ed100aa239be ("drm/msm/dp: Enable support for eDP v1.4+ link rates table")
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
