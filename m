Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71E3A606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 11:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ldqb4IEa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AcBhVfEM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D1A3010E94B;
	Sun,  6 Dec 2026 11:20:33 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2239310E946
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 11:20:23 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B6ALqSp685518
 for <dri-devel@lists.freedesktop.org>; Sun, 6 Dec 2026 11:20:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=EhAuZzvOVoZsbbh1m97So67e
 a0aTIforzjOXW2CN4zU=; b=Ldqb4IEaJcHZoZUifKlOFBoXr+utpCuzdJ1C2Yq8
 8+yS9p5EOwHUVP0pgVKwtHeO7EwRfT30sLuG0L04tl/OCPN0DWcHzsVX4js5E+6N
 RguD7+BYO3xkZW26Ulx+tu+tvNRKaPWrkxFAKOU53zP5/Ipu6N82Tqby9XqW3KCh
 pTid1TcnnGm2UiLjdPHuf9TqKXptSP2iRET8LnLV8qn6QawvUs//inVa/S3Iiabd
 B33HpqZYlSQxkyW5dk4e+b4vtTx4NqXm5pEgIvKI5x4mKQhnufcF1QFFJs4+5iUk
 +EcJ9Pv+HxtczS1VAFhNF84o6jbsD1B+7zm6iILpcVgDWw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4ukae-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 11:20:22 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94a75bc3bf3so368367985a.0
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 03:20:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796556021; x=1797160821;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=EhAuZzvOVoZsbbh1m97So67ea0aTIforzjOXW2CN4zU=;
 b=AcBhVfEMNxqF29Me2+bC2sZG9fCdUkh9Ahx1Un2XhKo+DNdYywkkPKro+pHM9ydGrq
 GqO77/Uiq0UVny2nTZLfh51TttH0PLT75D9FI2dmZzW019icNAfI03qWHYJGjS0z4eC8
 T8tcKfkSnyR+J8WoWORy0QqB13cRJsWqnyIzXLJslq0kIr5c7Xq2WM4gBjlQy5tEk3bX
 RU6T0fu/81Y7bszo0dTDN+i+fL2kFljvVkdZl3YoMgUaiXVzNk6PITFlh+gdbzMIC2xx
 pL98BCi+2D/J7nCEPuExRT9/KjcEIbit1PRzG7NUX6Id4JcaoCHSk5wqECruPWSeJ3JJ
 3XNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796556021; x=1797160821;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EhAuZzvOVoZsbbh1m97So67ea0aTIforzjOXW2CN4zU=;
 b=Ww2niafr9g9su9L8hHanVfLJBidfX6dLaqg9NLO66Am+aehdgTDbcjaBDBTWVp7hla
 fYADRXsrghCiOY9gBejpWojS9lKYRgFshukfca+2p5YMiUPH6EIZny5Snz4Uj6YLVQT2
 utbAykEOQILhUp+JgtZI5eyLVPwQ+V23eY5Got6VWpg24rk1hp9TujgLAmEEZkFq9UhT
 Ir36KxI9alk5ZNoaO+7rd+1F0zS/Qs7EwotsD7wFzqKu1QbfuUQaJqXlXmXClSSHw/vO
 u7CP2Iol7l11jZ81JbdLcfCFeN0NJC/Bd2PjgoV+YdyAE+s/eCZBJJz58M7h39BPOLIW
 1oWQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE+9gcTig5hiJ1x/r13+mpc6lI5WdOey4MeVe0lFeGlVlqahps1JbYeQ/WzbZQMQMCL02wg2x0J06A=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/69BdbmU7RkJXC/u9Yq1bU/YMHff1BtZPCywdNM0qZ74Xw3b20
 TPNI94Ir3fr+0AWYxwxw4iQd43mS+IV1/lMz5sCGgLF6qN+lnkzun9bDRgVlAtKRIV+wyR5aNc+
 XySzQ5cKeEH7wO6vGf/PcLxtWUtcs2KZsfU3hqn0Zs5M9bj3bYhZLjjlbNuYno3V3KFpqOy4=
X-Gm-Gg: AZFdTZctEWOQWfeH5a3augmQuyxWaJDaRBoCLSaIsHfrlL5SUTQ3UpP0auji8zIgv3a
 fpWlSOTrAPVWkEdjm/5fhpdpplZkgrALYLddYommCD5tv7+3pFKOU63YWJBPrCiJUJxdLXWczXx
 MhoeeaVqdoCx2zoGvetafu4B7RIMTTKbVjXVnNKY/AjlVUGSjmvEKJ3KpRUW/9O3O1YrNvzpMwW
 RdEC1CjzYrT5Z/tXA1iUFpOpTPoWniSPzRTN7m63ol2LA1FoPP5eTUC+a3jXZpE64BklKK/e+Tg
 g1iW3tbFh2a/T9LTDNl8/6SQPyFOpHs1QEpzb09mRYtN6rkaxbm+YEU+qrIb85Qp0n5x8FXn2qe
 16Q0X5WgG4PqDxAyTyNHKD9yIviPQpBKZli/WLEP6AScrGJx4EbR+I6u6QLHQRlob1DV1K+5N1l
 AoXcpYhAm4re2fFxViL1yVl4WlTLZGGlq3uP9eBNg0G/seqzhHK2UR1qO4c9sM
X-Received: by 2002:a05:620a:444f:b0:949:6b0d:7309 with SMTP id
 af79cd13be357-94a82e1b1c9mr1107035985a.75.1796556021530; 
 Sun, 06 Dec 2026 03:20:21 -0800 (PST)
X-Received: by 2002:a05:620a:444f:b0:949:6b0d:7309 with SMTP id
 af79cd13be357-94a82e1b1c9mr1107033585a.75.1796556021091; 
 Sun, 06 Dec 2026 03:20:21 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c398f76e2csm526432e87.55.2026.12.06.03.20.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 03:20:18 -0800 (PST)
Date: Sun, 6 Dec 2026 13:20:16 +0200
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
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] drm/msm: drop the CTM modeset hack from
 msm_atomic_check()
Message-ID: <k4vsxzxia26d3qm47t4wculy5paeozx6hvno4pucxfsun7qqsz@avrjtidk4ppx>
References: <20261101095754.33840-1-beat@softbase.tech>
 <20261101122943.8155-1-beat@softbase.tech>
 <20261101122943.8155-3-beat@softbase.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261101122943.8155-3-beat@softbase.tech>
X-Proofpoint-ORIG-GUID: 5A_6LGb_e5wADZMxd3yiSzbuE5ywHnKk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfX4+euikztmI5F
 PI+rovDhg7pgraYC1joMlZVvKd9IEMZwcZQBvisVvWaxy0kZzJS8RVJwByRyCySdiAJ0LaI6gkM
 dPUL/62hfEQkfq1gHTtYxDhi1JZ5g/4=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b1544f6 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=J3dXz60RvATZ9Ja-4_YA:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: 5A_6LGb_e5wADZMxd3yiSzbuE5ywHnKk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfX700WB3Ktf9B3
 x2zzaUL9bKlc0Rw1ehVvXH4B56iAVG37jLP0de4mzt57pT3dJlSPp+TArsJGohYPTJLgcBnat8O
 9hurV6EPsH8xq+xho+o6CZzXDkE41iFclpYy1kLmmeomvJF08YB71o3gLagQZ17PN2nnTTAacZj
 rcKahd7QQv63wx2gm7TjCcwOnEkzZN+muQmkaS2ulgfcxFJrs94mioecMjPlMNEoP3zaMHClPdU
 CB9w3mYylMzIpOXs6yeeKL6NoU0un0NbjEp1NApxUOzB/2n/K2XVrnW5IJPs/SD4ScClxESmv6b
 FMRHaNuwmEVYhSXOQUnWEPJNFsnzTRatIwA8K2hRzZmLUPRi24sdco353wxOPi4cRtX8GnhR3Ih
 h4BH0eIJv4oM9VzcjOFob4bo4jzKEcwFdxFDRuDy9cU+GVuaC5OyNYGXoKVJ/6ZsEi8bS8f/YkM
 pxj4pzAkuGzxADTS1fw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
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

On Sun, Nov 01, 2026 at 01:26:58PM +0100, Beat M. Liechti wrote:
> msm_atomic_check() forces a modeset, and sets allow_modeset on behalf
> of userspace, whenever the CTM property of a CRTC is set or cleared.
> This was added so that DPU could reserve DSPP blocks for the CTM.
> 
> DPU is the only msm display driver that exposes color management, and
> dpu_crtc_check_mode_changed() now requires a modeset whenever the DSPP
> requirement changes, for both CTM and GAMMA_LUT. The generic check is
> therefore redundant. It also forces needless modesets when the CTM is
> toggled while a GAMMA_LUT keeps the DSPPs reserved, and it overrides
> the userspace decision about modesets.
> 
> Remove it, as the FIXME suggested. Commits that toggle the CTM without
> DRM_MODE_ATOMIC_ALLOW_MODESET now fail with -EINVAL instead of
> silently becoming a modeset.
> 
> Assisted-by: LLM
> Signed-off-by: Beat M. Liechti <beat@softbase.tech>
> ---
>  drivers/gpu/drm/msm/msm_atomic.c | 17 +----------------
>  1 file changed, 1 insertion(+), 16 deletions(-)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
