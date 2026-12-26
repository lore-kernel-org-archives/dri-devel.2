Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D267606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 13:57:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ATHvhla6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dyTxPfy8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7087810E261;
	Sat, 26 Dec 2026 13:57:07 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F27910E261
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 13:56:56 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BQD6GM13599871
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 13:56:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=9BF/jqtm9hIUyx/TkteQctF2
 pz5Ufh6FTSCwIm/Brq0=; b=ATHvhla6XL9fGUtpc7TAljcmVvWtodz4MHwqvG1K
 JyFCApKXjR7Vu10DaHwWCef/WuDCtxALZPLBZsUyj2rYYlKFgJ1PsiqkM/cT5bcV
 0XdfkZST6uHtZEOwR7hAT2auruFCf+Rt0IOuhZoz7KAmd6uLn5AoALWkRxSn7PJU
 NfhvJbUIXbqn9nOx3DD6slTR7Xi1OC6twVcFY9GFm9HjtkFJ+Almvx+iWG6dAL7c
 DjE3o7ASlHrXf6/1yKzKkkAY2iDlRgk6gkOI3ihplBAhZhMgwPk3pbc7FsgNmOzr
 BdOM3O8AvqZNTzPbSYdL1VWMSkfulNFQaFGw/SgOUcOXHQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6rjrp75-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 13:56:55 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-953314b4437so823754485a.3
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 05:56:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798293414; x=1798898214;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9BF/jqtm9hIUyx/TkteQctF2pz5Ufh6FTSCwIm/Brq0=;
 b=dyTxPfy8Np8rtVSoqIEffIZeyLVm732fK8PjxIfuuzx4wF9qy6jDXTxqvL76Q6F9/s
 BOg51MEnJqOM46pzF2HwSt11YkH27ERmPkPuYLDclV6QL6TElxsiIkylbEROs+oVlKxN
 SlXhf6v0CXL9/xC7ic+ypwdWXJWkTA7Hiv6oYzs7Sm5/a0aXViLudLMZCM0Vap0CFpfm
 0KneVYqxZ3d6GKd/5gKCWa9rucHAuQb9DNRP+CvOm8usfDLfdgmgS9TajNN6fclIwlYt
 S05JRhZbbhugHk+HNnuUgOI2wADjcf+RkuEzDTufODvIQUMzdUhbB5HSFE29/QJ+Clw8
 qdAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798293414; x=1798898214;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9BF/jqtm9hIUyx/TkteQctF2pz5Ufh6FTSCwIm/Brq0=;
 b=wBIkE++t7o++dsfdbxI3X1HZ5rEE1b3MqlmRpWq1+nDgGG9J4jyf0xhJrcQWd2aDWs
 /fBP2YGBqqNnzlXZsipt1vskaemP10nlW+ltq6QQr9rUFFcm7yMOEmgF2y9+e8VpHAWE
 J0lzVOCbpAkKMZXZ+9YlvUu5rEh/fzAF8RpxnZaR42dOx8WJD1r0mZWpxsoTKBo75rlt
 Jn5iI22mkFma9LkWHmScletRGnoziTCbGrRXaZ1JP48OrmskUX2sHYJ7I25cV+adGQw6
 8USLNU51c0CMJWCiYL/Hf7HGDNgBFnidG0XrOpaVAMf69BP+2xsUpqDKBcA8o3vH/e/v
 lp+g==
X-Forwarded-Encrypted: i=1;
 AL+hErE/S0vF8h0paqwkyhfD1SdCBMC77Awiv2S+M3AIUWvGz63bqwXvDh3OVMMgzwrYVSyEeFCCV/xiEx0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG+jvw1vS/daK/+6ejXBQmjPWuXWksxq0LzVJ/mwe/mtwVE3ugn
 zADiC4pbf6TfrIT70Xw/iG4jje0GNgOSlvdTpGeDsZgIpuoaZebXbORpmzMPSlikyv0Y5CrW9ct
 q4RUlhxB3TFWcTJHgkQ3vDRVrudkBWi6XHWoEGi4DfmlPuWNIyPg8peSMh6gpOf9FknevJET4qE
 tC86g=
X-Gm-Gg: AZFdTZdAgtQIlTS/Ohr3hBpc/tgbpjjm9ToIf4YeftMHoQ+EpAshbbZVS/SuJYCHVIn
 eGpfwRJi5f3O0vVQTBDeojMmtuRiGHgc0radannAe12CqN8+UNIquc7flN8gHXHFdcBUMACby2H
 9qczMk8zjPzYwx5sx6aFmxrSE6aBVCRHhaqu/Ddsku5MmmTlTffoLCroQiwNMHiFNQuDNaDsWQ1
 XcG8g5/XmWowyxA4INMgCkP3bFNgZwpzgJPE5XOSH5KKSqy08FNal7ws9eyAgIqaZbkRPqL+6gq
 Jpzun6Kdwcxsv8hKhiVJL/y/6tUp0MGI5K+Z6b4CEozTrHwnnNxJXXS2ic5ez/hGRsvk/LzmRDD
 XNYIHxr2FkjMuIGoSxnI9Xwc43IDuUizWDIIhCkpcQd4CSrLPk/ongwXS2/LswZZY0aocsdEgbn
 Pc1dyd+YtW0RpHMIvIUJ1biewIh0nJxGHYcDUMxJ50jEDc2lY/gkiQynCirXk1qmAuRllHe8Cl
X-Received: by 2002:a05:620a:3f97:b0:94c:9738:ee21 with SMTP id
 af79cd13be357-9562c5d1dc2mr2641420085a.72.1798293414501; 
 Sat, 26 Dec 2026 05:56:54 -0800 (PST)
X-Received: by 2002:a05:620a:3f97:b0:94c:9738:ee21 with SMTP id
 af79cd13be357-9562c5d1dc2mr2641418885a.72.1798293414116; 
 Sat, 26 Dec 2026 05:56:54 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c5d8c3764fsm1203570e87.20.2026.12.26.05.56.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 05:56:53 -0800 (PST)
Date: Sat, 26 Dec 2026 15:56:51 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
 Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Douglas Anderson <dianders@chromium.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] drm/msm/dp: skip DDC EDID read in HPD path for eDP
Message-ID: <ylp4axuwuzrggdbohedzap2rctdexx7im73lo5iyc7w474vmwp@ntczkuipxcgv>
References: <20261225233127.23390-1-gianfranco.mariotti94@gmail.com>
 <20261225233127.23390-2-gianfranco.mariotti94@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261225233127.23390-2-gianfranco.mariotti94@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA1NSBTYWx0ZWRfX0WkT+5OM7Ik8
 pIPr7AtMfGswB1/rLkJVj0vrl/SwvfxJBe4ffqV0FD53Tn6uDjBBfuY0KQUsuEeSlwTIHi6kHTV
 ueWeWNbkTMwPJUv2Jyh8VTBV6LVT168=
X-Proofpoint-ORIG-GUID: fe06apJkn5tvWxMS3rw2k52FHTxp-AA6
X-Proofpoint-GUID: fe06apJkn5tvWxMS3rw2k52FHTxp-AA6
X-Authority-Analysis: v=2.4 cv=DYGCOftW c=1 sm=1 tr=0 ts=6b2fc7a7 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=pGLkceISAAAA:8
 a=Drk6YhFRgfwyTDix0FIA:9 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA1NSBTYWx0ZWRfX/sFeLT3YkBAG
 ng8b+i197Msye35o1eMiETj6j3aVZIWoIFYKauCcAkSYw4ElknK1YJLS0dIouhugORY/siAFelK
 YfKZ6fhogEkArs6TAw2vBSlZpbnF+qnuODkHkvg0jBez7K0miwCCa5uZMG8H0Irtf2EVs3TLfEo
 vOCpiQXr+wUDgjiNVNRGPBhyzuxdrfytu1GDlnEOIPLNpXqzvfBiXpGMX/wia0TZMLjqENc77ZW
 1Ohmha365LPihYhtsoRxuCegTEYKJpm+4s8BFbRgPFM7HME7a4mLXNIL/ON9B9976BdLxZgar3x
 s/SJaUcv4umgwjZM8fXFyjw0AFpHqfhK98iGzS0kw3e9OQ8QjpcJtRfiATjP2G1lIlPwmrcHSh6
 hQdwi0+OcmYNei7JixUd4DJY1mjVMLkak9fQ4UUPMN7R/ptpG9KtJedxzcR/sKWRKJ+nuAuhIUJ
 0y8Lyf3wameWHdD1RaQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260055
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 26, 2026 at 12:31:26AM +0100, Gianfranco Mariotti wrote:
> For eDP outputs (is_edp == true), msm_dp_bridge does not set
> DRM_BRIDGE_OP_EDID or DRM_BRIDGE_OP_MODES; panel modes and
> connector->display_info (bpc, bus formats, and panel quirks) come from
> the downstream panel or bridge driver.
> 
> Since commit 5bea90ad9743 ("drm/msm/dp: switch to struct drm_edid"),
> msm_dp_display_process_hpd_high() unconditionally calls
> drm_edid_read_ddc() and drm_edid_connector_update(). On eDP-to-LVDS
> bridges without an EDID ROM (or with a generic fallback ROM) this
> clobbers connector->display_info right before msm_dp_display_set_mode()
> reads display_info.bpc, and on aux-bus eDP panels it performs a
> redundant AUX EDID read on every modeset.

Could you please rephrase this a bit to emphasize that penel's bridge
driver, a part of the bridge chain, will handle reading the EDID.

> 
> Skip the HPD DDC EDID read, connector update, and EDID-based sink
> request handling when is_edp is set.
> 
> Fixes: 5bea90ad9743 ("drm/msm/dp: switch to struct drm_edid")
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
> ---
>  drivers/gpu/drm/msm/dp/dp_display.c | 21 ++++++++++++---------
>  1 file changed, 12 insertions(+), 9 deletions(-)
> 
> @@ -307,7 +309,8 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
>  	dp->msm_dp_display.psr_supported = dp->panel->psr_cap.version && psr_enabled;
>  
>  	dp->audio_supported = info->has_audio;
> -	msm_dp_panel_handle_sink_request(dp->panel, drm_edid);
> +	if (!dp->msm_dp_display.is_edp)
> +		msm_dp_panel_handle_sink_request(dp->panel, drm_edid);

Why? It looks like a separate issue, which is not covered by the commit
message.

>  
>  	/*
>  	 * set sink to normal operation mode -- D0
> -- 
> 2.50.1
> 

-- 
With best wishes
Dmitry
