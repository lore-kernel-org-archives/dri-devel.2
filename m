Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F6B606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 11:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IREGWpP3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eRfs3pRS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A5C6710E943;
	Sun,  6 Dec 2026 11:20:18 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3E22210E943
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 11:20:07 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B6ALJiL3529648
 for <dri-devel@lists.freedesktop.org>; Sun, 6 Dec 2026 11:20:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=j3ni14EphtIH8RqD6SKvNxnI
 UkVv4I2TrJYMBryAUGA=; b=IREGWpP30FAAa9g6TqUWbvm+IT7tKHVY22ZN23UA
 KukuC6YDCHdur2Zv/TpGW0jf1lDCBC67g8lx2JDZWrJ9X8Z+UCY3FwUu0l+zGqFW
 uqE3cqjTKFZylscyDl8aiVyUpmIkmkvqAUUSddEwkSRfTlV5q2VwswZzySBDzrZK
 NMd/3E6UASFIrqTx1+aJhbLZrIkzulxXsCjuiZwMCZ5N1tMYlV6aXQM45Mb92c3O
 QAkvKgpz09Fc8O9gafNtq5q6QYCywpg/NIVVq+CNi5Z25HS8ERJqXXl0zF7q70Su
 brOvZvKZJ5u8K714TnUIeDx9JwEaWIg1xe1sUFUNi94gcQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbw8bcr8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 11:20:06 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f1f2fafeaso272624585a.2
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 03:20:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796556005; x=1797160805;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=j3ni14EphtIH8RqD6SKvNxnIUkVv4I2TrJYMBryAUGA=;
 b=eRfs3pRS5QdeOFn8ZnBHVdeFkaiQhK2IUqa5wask/CgktrL50Do39m+/CQOMFrzwkv
 EVWARiV9K8NQAG/sEOt8cw3pQpU8CzuNs57acKEJAtdcxQvd3q3mQXSdHWEPqMyF9laT
 zVhGnvRy1MMR/Rjo1SS7U8qxignOaTdsKnCzmLPB1h9EkVHOZeLcQePCW0HRNoy4URqd
 O3jFPCbZVqwySCP0SA9XHoAWwywBJqdFdWhAAgpi+X33NGDFl2jCqFBXV1lUnyaIio+Z
 BtepxZk47088jS+ldrq5FTsHi5R57CIMk9NrUnNQMffIB1iJDLu4zwkbOAHVJ+Eq/Wvz
 c3OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796556005; x=1797160805;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=j3ni14EphtIH8RqD6SKvNxnIUkVv4I2TrJYMBryAUGA=;
 b=Z5qYxTMR9dRyudQJp+SCF0xfPYHKtqhPyTeNYDJ9JZLU/IpxKmV1CN9CBIw3BQDZjJ
 RJ0MdpOtcrBag/vgjWjv54A9QDMs7+ua33nR89Udwq4RR3bjwdfMhgCJ8pFs46E9vnTs
 KwuM6//IZTL8HMGIikOV4v3zeiAXpuwB3EVWlyC3CVIHu0O1ti27s9Y+3hQ/9uLBArtn
 B5tKLcXdXHo3hiQ+7g1kYO6VwO4lI7psFsqUCLU4JRcnV+D1+lV93m23o+UQ/6R86vmt
 +RRJ4408mkDYRDJGGZ/Y2oUMo74+/6gs3QaYcYNqjNHVCx9XseongqgPh6F+WZ1Ln6kf
 Y1mQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEC4oCOF3NA3u+ZvhvajgRWIFPQ0yYfVljF1KCVVbr5AR4+4/I5KIzpkOxtE0h01Px+A/6ONdXSSMY=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9nbEiNn+D8E6kqTcA6H1Dj2KrkP/WxQBseLmHFUg+24IApRc6a
 zbhAK8Td9NFT84swElYOnM4Gazmls5tq0hipBGYNhaL2ztcj7lPUtgnMhHg0XzN7S4b7R/zfopM
 i3/ZPy4FNQ5WFq29E/VjGp7GgRDnD95LLzMxWb6vT+eOFmK426ReudJx7fUM4rAxhw3ytPQY=
X-Gm-Gg: AZFdTZe+4ad9xlkyd1VecZ86wsucNqLQwh2eo/koXwsvTBCdaTEjSLCXTB8WVw2w95t
 avj88IdR1hTMjFzglE3OlxFMxu0YoNxZv1TOKf9oUf+ZlfVQgkaq2Vpr2llkfaJUSeIy3LqgYJm
 N/2U+nJc0O8vpQvCPrpBTO7DnxTGLNJJxYcc8IcqprPxTjmroWqf/0BWF1dAug8rPh2pq4kxf75
 DDGRoLGk4vk2C8MkT4Xg+gSoinRskKEPvurRhcHeqylUfkTbuAhnyZsJSL6qEgmTGqrgpHC0onv
 HQtQlB6izxfSDeVRZYUXVQwjhUeQMRCwDcN/s5kDevZ67TaEOIMSOKsGzTAvqIH00Hs2c27H6Az
 c3DuiJKxxeG3Q0FAhu/Njik3y+aD0NvvMju65SELvfsy8XKTjpZwmZqIwthehMCzsgvMqVNRJP/
 zMPTsrt+P0LUz0jP88IkEjpWvdu+b68tcZEVnmgBumhcJIo6JochTHGnzeMDnC
X-Received: by 2002:a05:620a:46aa:b0:93c:7f48:8f46 with SMTP id
 af79cd13be357-94a82692fd3mr1107526085a.4.1796556005474; 
 Sun, 06 Dec 2026 03:20:05 -0800 (PST)
X-Received: by 2002:a05:620a:46aa:b0:93c:7f48:8f46 with SMTP id
 af79cd13be357-94a82692fd3mr1107521785a.4.1796556004949; 
 Sun, 06 Dec 2026 03:20:04 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b0037de54bsm26455361fa.31.2026.12.06.03.20.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 03:20:02 -0800 (PST)
Date: Sun, 6 Dec 2026 13:20:00 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: "Beat M. Liechti" <beat@softbase.tech>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Federico Amedeo Izzo <federico@izzo.pro>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] drm/msm/dpu: don't reassign resources on color
 management changes
Message-ID: <tpfngokuaxjf7ivmjjlempirti3huclhhhscennuz4j3nqz6ji@3ovpkvfujlu2>
References: <20261101095754.33840-1-beat@softbase.tech>
 <20261101122943.8155-1-beat@softbase.tech>
 <20261101122943.8155-2-beat@softbase.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261101122943.8155-2-beat@softbase.tech>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfX4di40S0W/96m
 174Prl2IOqcXL2E+HLAWJAmUm4NZ/MaJzavhuJE089V5sCdl6aCP+VGYdD8gfZ4qvH9rP7BnO7W
 Z/BQqFSvT2hTL4iiXjCibHTI23heGJo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfX9qGbhLD6tbkF
 zGRqtx8JKWSuyzsdFA9uilNVk1LhGLZeQ3jZeeecSoH/1vtlpxXGnO8O+e2/HBJovMT9M/I3C8+
 XplYQlooCQKHSTZM+zT7UtlvKdSzTchQwM8x2bqoydtf611Dkcs1DVYrndvrvb8AaLjKjvqqV87
 7gqIICBUDhUhd3xwlMG7GCQZmhwC2PUl81JbIdqwbQk2yM0EiK9727hSbog2IeYGsJIysqTEqKn
 I5T6yUXLGmFHW+jHOfsnSOb9TYOziF7g7cRyFNLouqGMPDF8LOAqMbX/z2w/+chOyPOIS7PdqrY
 8y8rTnC/lGiqge/e6KEC1stMVs16lu9Is7uFIoGflpyUt6cUMzL9kcN9TYSVCBTLxyb3hUr94IF
 GisBNBvgm01l8DRLmmLfdP+PL3CvAKAiERFLZDvnahWjSnNCNh/XIcv35K10DKr63OCQZ5gmlF1
 5eXtox2hBs3GnvO8HwQ==
X-Proofpoint-GUID: xSXUC0FlzQs7c0tTAGP2QPWK1nqMPjC4
X-Authority-Analysis: v=2.4 cv=b7cncdGx c=1 sm=1 tr=0 ts=6b1544e6 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=e5mUnYsNAAAA:8 a=jVVUZ_fNmEkmwnTE8U4A:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: xSXUC0FlzQs7c0tTAGP2QPWK1nqMPjC4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 malwarescore=0 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060035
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

On Sun, Nov 01, 2026 at 01:26:57PM +0100, Beat M. Liechti wrote:
> Since commit 39a750ff5fc9 ("drm/msm/dpu: Add DSPP GC driver to provide
> GAMMA_LUT DRM property"), dpu_crtc_atomic_check() releases and reserves
> the hardware blocks of a CRTC whenever color_mgmt_changed is set, not
> only on a modeset. A commit that merely replaces the GAMMA_LUT or CTM
> blob of an active CRTC can therefore move that CRTC to a different
> CTL/LM pair without disabling and re-enabling the pipeline, and the
> hardware keeps scanning out through blocks the driver no longer
> considers in use.
> 
> This is easy to hit with GNOME/mutter on a laptop driving an external
> display: closing the lid disables the eDP CRTC, and in the same atomic
> commit mutter sets new color blobs on the still active HDMI CRTC. With
> drm.debug enabled, dpu_rm_reserve() moves the HDMI CRTC from CTL_1 to
> the just released CTL_0 while its encoder is neither disabled nor
> re-enabled. A few seconds later the display SMMU reports context faults
> at the refresh rate and the external screen fills with garbage. Opening
> the lid again leads to a stream of "vblank timeout" and "frame done
> timeout" errors and the machine has to be power cycled.
> 
> Color management affects the topology in only one way: DSPP blocks are
> requested when either CTM or GAMMA_LUT is set. Handle that case in
> dpu_crtc_check_mode_changed() by requiring a full modeset when the
> presence of CTM/GAMMA_LUT changes, and stop reallocating resources on a
> bare color_mgmt_changed. Don't set allow_modeset here: if userspace
> did not allow a modeset, the atomic core rejects the commit instead of
> the CRTC being silently moved to other blocks.
> 
> Fixes: 39a750ff5fc9 ("drm/msm/dpu: Add DSPP GC driver to provide GAMMA_LUT DRM property")
> Cc: stable@vger.kernel.org
> Assisted-by: LLM
> Signed-off-by: Beat M. Liechti <beat@softbase.tech>
> ---
> 
> Notes:
>     Changes in v2:

Please don't send new iterations as a response to the previous one.

>     - Don't set allow_modeset on behalf of userspace; only set mode_changed
>       and let drm_atomic_check_only() reject commits that did not allow a
>       modeset (Dmitry)
>     - New patch 2/2 removes the CTM-only allow_modeset hack from
>       msm_atomic_check(), which is redundant with this check (Sashiko review)
>     - Link to v1: https://lore.kernel.org/r/20261101095754.33840-1-beat@softbase.tech
>     
>     Testing: ThinkPad T14s Gen 6 (X1E78100), GNOME 50 / mutter on Wayland,
>     LG 4K60 monitor on the HDMI port (DP to HDMI bridge), logind set to not
>     suspend on lid close while on external power. Without this patch every
>     lid close reproduces the corruption and hang described above. With it,
>     closing and opening the lid produces no SMMU faults, vblank timeouts or
>     frame done timeouts, and both displays keep working.
>     
>     v2 was retested on the same kernel with both patches applied: lid
>     close/open, Night Light toggled repeatedly with the lid open and closed,
>     and a color profile change. No SMMU faults or timeouts, no visual
>     problems, and with drm.debug=0x16 no commit was rejected for requiring
>     a modeset, so mutter is not affected by the stricter check.
>     
>     On msm-next the patch has only been compile tested (W=1, no new
>     warnings), not run.
>     
>     The RFC "drm/msm/dpu: Force modeset if new CTLs have been reserved"
>     (https://lists.freedesktop.org/archives/freedreno/2025-March/036824.html)
>     addresses reassignment without a modeset in general. This patch only
>     removes the color management trigger.
>     
>     The root cause analysis of the drm.debug trace, the fix and the
>     changelog were developed with an AI coding assistant (Claude by
>     Anthropic). I reviewed the change and tested it on the hardware above.
> 
>  drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c | 25 +++++++++++++++++++++---
>  1 file changed, 22 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> index 42d0a529b..cfcc3556a 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> @@ -1516,6 +1516,19 @@ int dpu_crtc_check_mode_changed(struct drm_crtc_state *old_crtc_state,
>  	    (!clone_mode_requested && clone_mode_enabled))
>  		new_crtc_state->mode_changed = true;
>  
> +	/*
> +	 * DSPP blocks are reserved only when CTM or GAMMA_LUT is set (see
> +	 * dpu_crtc_get_topology()), so enabling or disabling color management
> +	 * changes the hardware topology. Changing resources on an active CRTC
> +	 * requires a full modeset; otherwise the CTL/LM blocks get swapped
> +	 * underneath a running pipeline. If userspace did not allow a modeset,
> +	 * drm_atomic_check_only() rejects the commit.
> +	 */

Drop over-verbose comments. Ask your LLM to remove comments if they are
better suitable for the commit message.

> +	if (new_crtc_state->enable &&
> +	    (!!(old_crtc_state->ctm || old_crtc_state->gamma_lut) !=
> +	     !!(new_crtc_state->ctm || new_crtc_state->gamma_lut)))

Disabling CTM / gamma should not require a modeset (it's fine to
continue using DSPP-enabled LM even if it's not necessary). Only enabling any of
them requires a DSPP.

> +		new_crtc_state->mode_changed = true;
> +
>  	return 0;
>  }
>  
> @@ -1534,9 +1547,15 @@ static int dpu_crtc_atomic_check(struct drm_crtc *crtc,
>  
>  	bool needs_dirtyfb = dpu_crtc_needs_dirtyfb(crtc_state);
>  
> -	/* don't reallocate resources if only ACTIVE has beeen changed */
> -	if (crtc_state->mode_changed || crtc_state->connectors_changed ||
> -	    crtc_state->color_mgmt_changed) {
> +	/*
> +	 * Don't reallocate resources if only ACTIVE or color management
> +	 * values have changed. A change in DSPP requirements is turned into a
> +	 * modeset by dpu_crtc_check_mode_changed(). Reallocating on a plain
> +	 * color_mgmt_changed would move an active CRTC to different CTL/LM
> +	 * blocks without a modeset, leaving the hardware scanning out through
> +	 * stale CTL/LM state (SMMU faults, corrupted output, vblank timeouts).
> +	 */

The same.

> +	if (crtc_state->mode_changed || crtc_state->connectors_changed) {
>  		rc = dpu_crtc_assign_resources(crtc, crtc_state);
>  		if (rc < 0)
>  			return rc;
> -- 
> 2.53.0
> 

-- 
With best wishes
Dmitry
