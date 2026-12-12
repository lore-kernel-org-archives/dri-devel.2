Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 917A9606A31D
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:18:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QnHVjK3P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d3Zykg8F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EFA6410F115;
	Sat, 12 Dec 2026 23:18:01 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 48AC110F11C
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:50 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCIaUrZ3860086
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 1XO76aZ8H1FHB0k0t5nx63UzZNcbTaz4dW5uifHvnFU=; b=QnHVjK3PpoANy80g
 /JQoPIz2NYBY00AYe52t/kvoz1NTSgYGhm+py7tayS+ncFzfp+qJmZzpHjn/OA4B
 kjrnKuK90rRoxlKOsQt9IEBsYLzCxkMIkX65E3o9hPRtLFUEIDizLbvkyAdFYghV
 u3LkDij3lddHhX2joCDgl82SiviPZZOLFqIEN/Mn4/BEb+6RNCuhjFh12I/6/HnC
 KqOm/H4q1+3F44M2NuK5WxQ6mfXBGbagnPkssAhclbfLpTwfF1Fp9B3iS4YWI4hJ
 t1/7tEyYphj5WuRWwr4H73W3pB+9OhJYxH7YoQI0sJkfGz1wY2+2zB3lnWAwtU9s
 C7WibA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygd9keg-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:49 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55daa76673aso60783321cf.3
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 15:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797117469; x=1797722269;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1XO76aZ8H1FHB0k0t5nx63UzZNcbTaz4dW5uifHvnFU=;
 b=d3Zykg8FzitGqhukmcl0lkQj9msbpoct6jKCMxhtY7hxW9loMciHzrgLlkUjHKcTde
 aNMscAoEXtvWskPT9Srj4W3JCMxqy0WgfY8n2uWXhLhMKPmmXl3ZGJDhmX+3osaBj2Ze
 Nolih0unVBbMuDHexhyqtqzlEIP0JABYs+pV3en3jt4drYn77VWL6g7ZbTUo/tqUyGVz
 zs/jHMf8HrVvU/12pt2HhRFr66F2MXmYCRL/mwwvK0vCvQi/iAK8FW3/fVLFvDZ1qAnc
 Pw+CvY238qUTVmdBOanCRkoAIstzdtDfWcu1jTgtu4oPHib1bvGt/RFxHR59QXNTFNGs
 PC8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797117469; x=1797722269;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1XO76aZ8H1FHB0k0t5nx63UzZNcbTaz4dW5uifHvnFU=;
 b=SwPlfuvfFZF0vsHubHGFVvA8/mcYrZgK7R++R0150gvnairRV69CvZAL68PkKAmc8n
 4lqT2BLV3nfB+sOZBqD/2vqaJORTUHAoIzyz852K2W9+L8KHp8BUwBYnRPkYltyCjmpn
 Ytg1PYyH3ofMZuB2LhdC1QmBi+zxAyny/2l3bgyUfXZBdrVWzC+Dkc2hqTsR3vnrxEu9
 uJvpvcqr6QxvRNt3f1XOKcScBHAN3Suf/V7XagGMrjt3f3bEWho2YzsvnHqHz0EJtVPL
 +520Jnzxxeot2346jO8RnY8QYOgt3tRCM34G2fHRgiA7pWa0zw5FcTiJ6A2SHe4NDvlg
 RF2w==
X-Forwarded-Encrypted: i=1;
 AL+hErHkPSq2SBSK9oRoBL/VHRNmf4HajHP/oiG0FnrPTquzCKvIb3jwXPVVjeBJkMGs5bGTmE9fg8QbcJU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+nVz90g3umMymWL36/vSC4GXOiC4NeGRPrSHu85BoN9u6K9TGF
 qdUZo46708DFY3C5LEeA7mdxduZHRnif8YsNy4Mso4U95/sFk1oGBeznBImO5+g0kLrRDMbPoPK
 kZMiGf5vuVrV80ot500QGbvDvOgnFb/LkZVfQV2BH+do+2L5j3c8J68GLaF54znPlaREbTvo=
X-Gm-Gg: AZFdTZfnIIq4nJMB6QB8MSs93BqxUFuKfP7+KBtSJkfoGHdxalrWrc2vMleyoZxpt5O
 lMdcVMEKLj32ceZt8lsi8wVlLbvofs9+61Hzzld78rO7ySQHQvGkMlsdSeLi7nX0/zPlUpD7rGt
 YG0PLUOm1F27Vfbmgi89kfdM3xNMm8XLjRPdZnbEktnb8+jiwnZaqiOahmRsUhdc721Yk68AbGo
 bNRwq9aIW4lxJmhcKcEVa09sgoQowpw87cftzKjtpDYo3v+r03tI/xTG2pO7UGLzLKIySKwttSQ
 Fm997XNZQPTwQvyLmqnnJ1p+XGKLrr+73snxNKkCuqFDHriuuLjcBRZpVhjsSj67fFvmU87Xf/l
 W0gZWH7+GeEy7HDkg4X4i7IUhSm4rb3zvgp0a+vmI4mdubKxz9Z2EnOxAgbuDcdA/8IliTa3KqV
 J+DZmgsGvluvVYfClxRiU6zwVm3hwOhTkeczYdjCB7H/3qD7wm9BZZyEz+3/SIcg==
X-Received: by 2002:ac8:5fc3:0:b0:536:d47:82 with SMTP id
 d75a77b69052e-55ea9c99741mr45139131cf.10.1797117468661; 
 Sat, 12 Dec 2026 15:17:48 -0800 (PST)
X-Received: by 2002:ac8:5fc3:0:b0:536:d47:82 with SMTP id
 d75a77b69052e-55ea9c99741mr45138721cf.10.1797117468224; 
 Sat, 12 Dec 2026 15:17:48 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 15:17:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Archit Taneja <architt@codeaurora.org>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Kalyan Thota <quic_kalyant@quicinc.com>,
 Vinod Polimera <quic_vpolimer@quicinc.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 00/14] drm/msm: fix the error handling of the KMS init
Date: Sun, 13 Dec 2026 01:17:29 +0200
Message-ID: <179711279325.3092400.13635867136347554963.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261127-msm-kms-destroy-fixes-v4-0-242b0a3f8e47@oss.qualcomm.com>
References: <20261127-msm-kms-destroy-fixes-v4-0-242b0a3f8e47@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX108DtoqUO3AX
 9AUy9NTUODgG4iLbPHti043Jd5dIq3am0WY5/lEVZgiYs6GTSiz+hs3r26EfxNCuT1cpClQMCCB
 uc+Q+b5dfax7gcNM+aGX+9M6zvQnZ3/I4qdGR/eTp0iOb2ZPI64zY4gL514T7zYFcorJ/a5gx+0
 e7JXnc7WFF7hOor0wQONu7VnYI2ei/l0MI+SAQ/1nk+wLJQsoqMlNNl3rhyTnvn+SHKsBeseM7y
 Vtbipxx5oe38wxEQJBrYGq2X+cCFfFK7tHL9LkeSWBAaHNLpd2hTuBKxbFBA+5mY8bpcX9LBvbk
 mEWh1KIon4oGK2kFBNRCEpYBD43kYvz4sogCWItXjAl9V6iXH0G9aWXxP3th5X5D/drec+a//vN
 jNyVk4fWA1XHSC6I/2+G8aL+DKttAD1TJ15sW2xFeWNdEy3TkyvywiI5BkCADsTx693MG9JfUhj
 hZuhnMta6b18MI0B8zw==
X-Proofpoint-ORIG-GUID: MZsAW6UzHqJdnkNYYfWXexCu1kGzbqaI
X-Proofpoint-GUID: MZsAW6UzHqJdnkNYYfWXexCu1kGzbqaI
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1dd61d cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=e5mUnYsNAAAA:8
 a=37jTGJZ72J9X18cSg4sA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX9Z+WvRCYFvfo
 O/yODmbVxDf5BBmnoVbgviHQPBReX6vSvW+P6AOnx8uv0+6p8+rXzoK3DphIB4uIFmE7KlOMsX8
 buklcoz69huZEfFlwOV9orCpQwviXoo=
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 21:44:13 +0200, Dmitry Baryshkov wrote:
> When setting up the KMS fails, msm_drm_kms_init() cleans up by calling
> the ->destroy() callback of the kms driver. That makes ->destroy()
> responsible for tearing down a KMS in any state, from "not initialised at
> all" to "fully initialised", and the drivers get it wrong in several
> ways:
> 
>  - dpu_kms_hw_init() and mdp5_init() already clean up after their own
>    failures, and ->destroy() then finalises the global state object a
>    second time;
> 
> [...]

Applied to msm-next, thanks!

[01/14] drm/msm: fail the snapshot init when its worker cannot be created
        https://gitlab.freedesktop.org/lumag/msm/-/commit/25d34a64782b
[02/14] drm/msm/mdp5: forget the hardware blocks of a previous bind
        https://gitlab.freedesktop.org/lumag/msm/-/commit/965f689d1d5a
[03/14] drm/msm: unwind msm_drm_kms_init() on failure
        https://gitlab.freedesktop.org/lumag/msm/-/commit/cb59a53567c8
[04/14] drm/msm: order the display snapshot sources around its worker
        https://gitlab.freedesktop.org/lumag/msm/-/commit/25018d976cc8
[05/14] drm/msm: clean up after a failed msm_kms_init()
        https://gitlab.freedesktop.org/lumag/msm/-/commit/95d4b0dd0d19
[06/14] drm/msm: let the kms drivers clean up a failed kms_init()
        https://gitlab.freedesktop.org/lumag/msm/-/commit/6ed71d88730b
[07/14] drm/msm/mdp5: unwind a failed mdp5_kms_init()
        https://gitlab.freedesktop.org/lumag/msm/-/commit/525d702a3576
[08/14] drm/msm/mdp4: unwind a failed mdp4_kms_init()
        https://gitlab.freedesktop.org/lumag/msm/-/commit/78f50aaf3d28
[09/14] drm/msm/dpu: don't tear down a failed hw_init twice
        https://gitlab.freedesktop.org/lumag/msm/-/commit/1d856f1b8a4f
[10/14] drm/msm: tear down only a successfully initialised KMS
        https://gitlab.freedesktop.org/lumag/msm/-/commit/1dabe23f94ae
[11/14] drm/msm/dpu: clean up the self-refresh helpers on teardown
        https://gitlab.freedesktop.org/lumag/msm/-/commit/5d873089cc96
[12/14] drm/msm/dpu: unwind a failed dpu_kms_hw_init() step by step
        https://gitlab.freedesktop.org/lumag/msm/-/commit/ab9c6c7c9267
[13/14] drm/msm/mdp4: disable the vdd regulator on teardown
        https://gitlab.freedesktop.org/lumag/msm/-/commit/ee9bc9eca416
[14/14] drm/msm: drop the runtime PM flags from the KMS teardown
        https://gitlab.freedesktop.org/lumag/msm/-/commit/79ece3559874

Best regards,
-- 
With best wishes
Dmitry


