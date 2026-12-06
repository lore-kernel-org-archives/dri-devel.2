Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD3D606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 10:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L//G1VFK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RDV7XjwI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D57D10E114;
	Sun,  6 Dec 2026 10:37:36 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 26D4B10E242
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 10:37:25 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B6AL1YQ2513247
 for <dri-devel@lists.freedesktop.org>; Sun, 6 Dec 2026 10:37:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=hp8/BNVJBJi1fzEdlGLl0ITZ
 bZPI0Th5EiLHbsrhbjQ=; b=L//G1VFKpenYUPcwbtFGt48KHyCTIbcSDHRbdpln
 QHCv/HEpVjjFiK+lI3C7/Pc2rqsPsLKtEZH1rPB+MUtfrLIioK+7w++ot2/VLA9+
 GRbQnlbH8MuV0Vm9jhS4yaZNwaMy2imCDVAjEKgXLfhGHLAvaVNPpRdP6u9kqypS
 Dm7bdAtEZ5xgTeKVYsD2zLPlb0Hop8bBZ/rgveTEkOgM1R2mXwFleAR+tF2REXsT
 9ahvNS52rQ2HwJuY7KEl8+FQPJ3pn76lAZ1AxK4qXh5OYw/d2e5+HgA7/z0GS1BM
 f8gF3xIAx20NDi3cL6gL8XC4cIoo9UM4T/0nSHSuDF375g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvubes-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 10:37:24 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55ba5fccc4aso54172541cf.2
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 02:37:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796553442; x=1797158242;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=hp8/BNVJBJi1fzEdlGLl0ITZbZPI0Th5EiLHbsrhbjQ=;
 b=RDV7XjwIQOc7fjfPN/pcL8mMwZuTuvEq0TT82vkAtGAz13drKfA5Y1jUiihQbWnt5T
 owhlPAjDo3+VhiMWVMAlzJrcdcIP319kIjL2a/avu2s7wtttreut9zownsbhqXlPzWH7
 BRnz1k1H3pc0/A50W8u48+UX9UcVUH4zm74Ym3NvELDUPih8rqI5s9m3oLTIn55M48iD
 bYlQ2vj+8FQC9xZwHInQaYp4Si1YsN09jBcJML5TsGeGDnGXQFwU4yLtPYHPDoUhDQNa
 cgR0LeCWAsxkB88/lkPEi8oereZ0ZUqWS4xnsQm4hnGkX11CJa9mLKMhXnNzcRmc9pW7
 ELtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796553442; x=1797158242;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hp8/BNVJBJi1fzEdlGLl0ITZbZPI0Th5EiLHbsrhbjQ=;
 b=lgWgePbaaaDNnyDRsrByn0LANNV4iGFSqO1BH5SLq67gLD5Nget9kEgWkFhK0wCqCS
 Dpk3vhrfJShoBQRvs3In/zyo1pNPzT0nz4JIDArtexyxOz0AZou1NaaLKwXqMm5hyn/6
 s0FTBvbDwMOQLLqYzu6aHntOWMZy2fht2thlNiym5jrcEWlDXsLyvLThrsDdBPG6E+W6
 wp78kTkZ9vXLR6ciZT/4tEupx8H2XjRITuRu1i7R63FVeSMftO4wYIS97kYgiKf40TNf
 WMU1aeSxYFYlXp1VVP4ra+AODXw1xo/8J84GmoOEeaIfvxV+/EpEE2nIwRgy4SHDfEAA
 qD8g==
X-Forwarded-Encrypted: i=1;
 AL+hErHmkQ4fIOekbZ840U5bcxqfSbNSfAahca/DbJU25dcMeNzxx8d0keCUOohCbg3QOKR2nR9I2yTJcjM=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8MO9xzg/DHeqRxpZXlRomBn1ycZ35EbmUAGH/hwO2pyfbljZLn
 QI0qF5Xi5tRj3gbqZPig52PKYrQwggvdjL/nMHsYljlJ+tVhvs0n8VC+ZrB5ZOOmO4mc8EpkhNQ
 vVg8WLMjhl2qsRqgmjUUZFD+oGZe0033l5x9cL5NSdatZSHvoAkltSJqwCQHDeLXJFv/I9NE=
X-Gm-Gg: AZFdTZeHxEdH9VNg8IvOv+Q5a6P5KIC6eOoauniJtkla6FB9lG4vzk88ZGKhjb3mqa9
 J22MBe23pvIHHUSIRn4FKx9ykR74EIvcXW4X7Ke5HeqobPiiuEvQlye+YoQ+HLWFAkH5zj+yOFm
 tq1Gw1Ottq+lmIHObjN1ECIjssTMUZlkR5MdHihOm1tkZQZDP9n1bXRNyLo8+4pv6D5IM8oH1Jd
 ocK1u0QfI2/s8pr+JarzOlhoL25CgINrfL7QceQgitYUZLyYwfO7nTxjVx9F/5zYhUMsF6UQgxv
 ZewIuBqW//2Zpnh440URM+fUWLIl5i+uTyMI7w2LMJZ/3xopQjNqKIjId7+r8+rRjQpAUxwZieu
 ZK8QwbvHl0sVRoLPo1Lyc8qqu6Faen/GsR3eFUeQUwNexwheUxdPy7GajKqorQOMVw965mID10o
 N69evdGWR++SCPT7KfyuOG5O+LoFUhqxCHNVkJGW2FpSwHhFuzMptmAS59zIvY
X-Received: by 2002:a05:622a:4c7:b0:55d:3695:c1b8 with SMTP id
 d75a77b69052e-55e38598333mr105017781cf.11.1796553442551; 
 Sun, 06 Dec 2026 02:37:22 -0800 (PST)
X-Received: by 2002:a05:622a:4c7:b0:55d:3695:c1b8 with SMTP id
 d75a77b69052e-55e38598333mr105017561cf.11.1796553442082; 
 Sun, 06 Dec 2026 02:37:22 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c384a8a255sm2208155e87.57.2026.12.06.02.37.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 02:37:21 -0800 (PST)
Date: Sun, 6 Dec 2026 12:37:19 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Robert Ijtsma <robertijtsma@gmail.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Stephen Boyd <swboyd@chromium.org>, Vara Reddy <quic_varar@quicinc.com>,
 Guenter Roeck <groeck@chromium.org>, Tanmay Shah <tanmay@codeaurora.org>,
 Chandan Uddaraju <chandanu@codeaurora.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, Kuogee Hsieh <quic_khsieh@quicinc.com>
Subject: Re: [PATCH v3] drm/msm/dp: clear AUX_TRANS_CTRL on reset and enable
 HPD_REFTIMER
Message-ID: <lild3woa2hzpav34pyw5asuxhgnj3isaeu3c3jiabhbvvjohhq@nqoxijcotdq6>
References: <20261127-drm-msm-dp-aux-resume-v3-1-2db151decaab@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-drm-msm-dp-aux-resume-v3-1-2db151decaab@gmail.com>
X-Proofpoint-GUID: jghw7u6x-Y6V-ez8kKVelRCfRgmOzTHR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfX0F06uFmS6dON
 DaNfF7zmEs6UTPMondo1SIxo7887emlhub0E7A0VYGTJ+zbbfdE2JulnyKtoRVFXN265Yxy5hYE
 a3KUHRpim4XlQdGOxwvX1VtVLqw/6SO5LxXzOcAzqRba79nbQhyk1g3POR6crwfHOv3qhsl20NQ
 b1I435mW494uZUvWh0sj54DisSbwxwSb/InhDoF9GzbHh9qgurbbIqhLwjGfK0qH/DyFV1uREeN
 asl6834D0bLo71p22+3CZ3qmxLmX/XMqFJUoQdtURLE6tUYZSjhyJ3OJGcFx7vted0rMdZLZthT
 Ts/W6JV6dXXE9qu65RiMWCw1/7crkSDy+8Kj77QFiMqVfhvoyUGjv3bhHnGc2rofmYz2L+J7FEW
 cuEvEImAgFgNjmkYpD9nsElotg/Y6SrGgIJeELkQn2Oma13riJtt8olG9DGLMF3bppsw/DTJgxT
 fSGMnv0idSAKB4tTfBw==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b153ae4 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=c-djrjcYc7DrJ4U3EtgA:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: jghw7u6x-Y6V-ez8kKVelRCfRgmOzTHR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfX92CMSHZZ6gb+
 xfeB41kTi+KqnxeI6NmiPaz4sOOveV1e5yHplD/nnpiZfdfEYuy6XuJyG+ruCCLOmpq5dxRCjYL
 Jq8MzqolUcip3oGSBN6+TzJQOIWfpDM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612060035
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

On Fri, Nov 27, 2026 at 03:27:06PM +0100, Robert Ijtsma wrote:
> On boards using an external HPD bridge (such as Microsoft Surface Pro X /
> SC8180X), internal HPD_CTRL is never enabled via msm_dp_aux_hpd_enable().
> Across runtime PM or s2idle suspend/resume power collapse, several AUX
> controller issues prevent reliable link re-training:
> 
> 1. msm_dp_aux_reset() does not clear REG_DP_AUX_TRANS_CTRL before
>    pulsing DP_AUX_CTRL_RESET, which can leave a stale transaction bit
>    latched across reset.
> 2. msm_dp_aux_enable() relies on msm_dp_aux_hpd_enable() to set
>    DP_DP_HPD_REFTIMER_ENABLE; when internal HPD is unused, AUX timeouts
>    can stall after power collapse because the 1us reference timer is off.
>    Move DP_DP_HPD_REFTIMER_ENABLE teardown symmetrically from
>    msm_dp_aux_hpd_disable() to msm_dp_aux_disable() so disabling HPD
>    polling during suspend does not stop the timer while AUX is active.
> 3. msm_dp_aux_transfer() gates msm_dp_aux_reset() on
>    msm_dp_aux_is_link_connected(), which reads internal HPD status and
>    always returns 0 when internal HPD_CTRL is disabled, and also skips
>    resetting AUX on hardware DP_AUX_ERR_TOUT timeouts.
> 
> Clear REG_DP_AUX_TRANS_CTRL in msm_dp_aux_reset(), manage
> DP_DP_HPD_REFTIMER_ENABLE across msm_dp_aux_enable()/disable(), and
> reset AUX on both transfer errors and DP_AUX_ERR_TOUT timeouts when the
> link is connected or transfers are enabled with internal HPD disabled.
> 
> Tested on Microsoft Surface Pro X SQ2 (SC8180X) across s2idle suspend
> and resume.
> 
> Fixes: c943b4948b58 ("drm/msm/dp: add displayPort driver support")
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---
> Ensure AUX reset clears REG_DP_AUX_TRANS_CTRL and msm_dp_aux_enable()
> enables the 1us HPD reference timer even when internal HPD is unused.
> ---
> Changes in v3:
> - Check aux->is_edp before DP_DP_HPD_CTRL_HPD_EN in msm_dp_aux_should_reset()
>   so eDP boards without internal HPD wired still reset AUX on errors.
> - Route hardware DP_AUX_ERR_TOUT timeouts through the ret < 0 retry and
>   phy_calibrate() path alongside msm_dp_aux_reset().
> - Link to v2: https://lore.kernel.org/r/20261126-drm-msm-dp-aux-resume-v2-1-3324420b6770@gmail.com
> 
> Changes in v2:
> - Move DP_DP_HPD_REFTIMER_ENABLE teardown from msm_dp_aux_hpd_disable() to
>   msm_dp_aux_disable() so HPD teardown during suspend does not disable the
>   1us timer while AUX transfers are still active.
> - Reset the AUX controller on both transfer failures and DP_AUX_ERR_TOUT
>   timeouts, falling back to aux->is_edp || aux->enable_xfers when internal
>   HPD_CTRL is disabled.
> - Link to v1: https://lore.kernel.org/r/20261125-drm-msm-dp-aux-resume-v1-1-17f5a40b9a61@gmail.com
> ---
>  drivers/gpu/drm/msm/dp/dp_aux.c | 36 ++++++++++++++++++++++++++++--------
>  1 file changed, 28 insertions(+), 8 deletions(-)

I think this still needs to be split into several smaller patches, each
addressing a single issue. This split would also provide a more exact
Fixes tags.


-- 
With best wishes
Dmitry
