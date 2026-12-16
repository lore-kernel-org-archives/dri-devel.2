Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB54B606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMdiLPvU;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aMu2K++r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0575F1128D8;
	Wed, 16 Dec 2026 13:38:37 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE0F51128F6
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:38:25 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBbEaq3506338
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:38:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 G3Oj95qL0KD/VPRINvx86gQjhTisne+jopuobn9B/N4=; b=NMdiLPvUZvGbRdMj
 MRPqJ3RhCnCh8IdV8DW4Jz6mF4N8e7m0/2YBRcyv/iBt10Dm0YFaCh/7/6AfO83k
 4Hbqt144ATVyhAcu40pf8QCvYh5y66kpOpaLRE6xK0suXU/xZxcGmHP+mZkmfJ87
 HPZbXdnmAG6N1IKA6hFEVrGtrZZO5chQLQWadX+zVjcsOdEvf3WST4d+/l89wl5P
 kcmUjVs+px2+TM/Osl6QyD8jbs5ed6SLD9UZ8kxLhzvBwww9jCGjqOvUQVyCeVNh
 UGYrRGBHYMNYNBEO9tHBqTWlvOYsFjwULf5ttmQ3ko1USSIQIDuGEQtxlUW0yDnZ
 smJT3Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7u6jh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:38:24 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-94ca150e6f0so37218885a.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 05:38:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797428304; x=1798033104;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=G3Oj95qL0KD/VPRINvx86gQjhTisne+jopuobn9B/N4=;
 b=aMu2K++riP8O5wI1s8+wjIT5MDbS5jvQ6aPg1ATeg1UhTWrRpT1KFzX6DVd3ifHVCx
 vTBezS0dU44S1iYFsa7VEwLa1KKwi3YvGz6hpOk1hsjHIx351EnjbOQVayevr0gO+piB
 seWcVsiYJse5SF4Fp7UOTgh8mjTlJmbNUqM6O0SRXmAVn+t7PYrkhelRN5GO1Kq/OUIZ
 /0/9DGQx5Svfzdy5LPTStUGULflX8jgMD6z2y4RGNHEp20qyud1ikYftmMdX1Iizua3c
 ViqGIXsrcQ1pKKmsLl5hEu2ZSQTvDH6t6Uh5RAD4Bbdu/xoTL0t8rPDdRYZ47TdjQRDl
 qJpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797428304; x=1798033104;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=G3Oj95qL0KD/VPRINvx86gQjhTisne+jopuobn9B/N4=;
 b=bYISz24uJGKiQCVCjaD+lI+FgCVlsYPKSZMAnRVSnZdrdwDEyT2dI3R4P4Ve0NBSqK
 EIZ9hFxz+oTNNzYD4Un7rMFCBhrEGJII4N9kHUJnHBqNuhxIpaQvrKSgB6Xp1mALMjQD
 42kUmItyTA/xO11NuQ7YszU7dj0336XvEfIyyFzcoHoEdQu85RAf4S1/7eWyw5RtdB4v
 z8S/QkSxCMRRE/1AT74vFIFodJlT9DeerHxuFF4oV5BOfc5CsT6JxMlHeYn0/Yduqz1N
 KbTz2d6gD95WghIG7o8/4KG5J1V9yYUu5K0/D7kK7GEbe9txQRQGuetuKjBAmFXiCX7F
 Jmkg==
X-Forwarded-Encrypted: i=1;
 AL+hErGQxaUKEuGVgrAI/olYnSwXoqGbtJc6zaKFNEzMhzUWFSxLN3zohB/m8m5ox+btDRz8Nj289LSq0YY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGEoDxqvECwBKG/C7C+Z/7BPzgoAi3WP07fKiAkggfNWocgpMtE
 ov38x50Tqiyq4CLGPn14SBI5+MxcMg8kJu8+tWiOLecJGv4GzoPJbx08oPis2Xn+dnvxfhyz806
 93TvRh42t6FRvR8zlC2+XvKCagoB21KWQRzFz0A7us44tY128EIAIL0w5AZ56/RfcrQCEpho=
X-Gm-Gg: AZFdTZdFoVsYzgmX/qwF9AGInm0V+gdnOXUxLehEH4mlvmunuYmwFohjBck5gjqpXUg
 E543KEoxAw5+w3oL+gQO+SIRIvaHUJMDtWlFuiyo+MEbD73YWvBmUlIMI8rF9g1VtwDNxns57R7
 nJ59Of6g/2QCQFOGMo64Wijd+Kl+j6ow5iHDpGuOui0xMU3aSbFJsr7zGYi6hwyTZ4PyZD+oEkh
 fY5UgdLHHM8hcSI2KittPBtp5pedO8u4Wvr70/h6Ho0hyDYu4KNP2Zn0004O5O8DxTTYH6nNMgs
 DBb7pxKNFQbZpmYZAyIkjF9s4HbpspHBXuSwmFG+KnEQtB7TkDVvlIfJLIx664hBZ4fQfIOyluR
 Z0DV7d7i0mkG3+jPDtDFFAx1DJ8s7oBI1wpmmv/G4ElaBrOm0+fk3kWV4DIUKHdMjlmuH8HR7bJ
 oq1Hbi2A==
X-Received: by 2002:a05:620a:2403:20b0:94b:7909:b201 with SMTP id
 af79cd13be357-94d49c05617mr413501785a.4.1797428304100; 
 Wed, 16 Dec 2026 05:38:24 -0800 (PST)
X-Received: by 2002:a05:620a:2403:20b0:94b:7909:b201 with SMTP id
 af79cd13be357-94d49c05617mr413497885a.4.1797428303622; 
 Wed, 16 Dec 2026 05:38:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c8fe53b4e6sm1083537a12.22.2026.12.16.05.38.20
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 05:38:22 -0800 (PST)
Message-ID: <58ab300a-e5fd-425f-97b5-9ca26cfe56b5@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:38:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 05/11] drm/msm/dp: avoid synchronous runtime PM put
 from HPD IRQ thread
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
 <20261202234640.9379-6-gianfranco.mariotti94@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202234640.9379-6-gianfranco.mariotti94@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX7pB23WpLzY3o
 SpYGjxwW1ii9ocq+fZQts8a7HNAe8rUlEsJtaytouIxjkzoKmbfvPyBn3N4HgTnDm3aeSoqxjBN
 /H6mzU/USoYQKCFXp3wp5uVl2rmJsm/qcxWKp/wWVqHMxxM1pUXq8wjQFIfEqsn2p2Aaw6PQj9v
 TaEe44ABekEDd9UpWahklnWZ/feIDoIk8Gl3d8JRdf/fICvVQdW08QEGq0rxk5VRUhkgrf4mgv2
 QOzi1yyO+tlEpIEAcFQy8bNQk9swj97DvWZc/ZMG3fXo2XCrkWXxOcfHD7BBVKsTysMrm2CFyXd
 99T2As9hnVW5+cPeuJR9nJ/44eD7qShVskvZGEQFjLjs3udHpD9KEZUL02yKR/D5nLntR7xK2oN
 P+dTr4X8R14l/313BxLeAtDHsO/LY6D0EiWEFpPZsLnG+Y93U1Y19A9C1+25/Cb/5Z71Vwwgs/a
 44VX7BkbI4lBkVaC2AQ==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b229450 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=gxl3bz0cAAAA:8 a=pGLkceISAAAA:8 a=fS2nM5CqOGkhJeq0KvQA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=kiRiLd-pWN9FGgpmzFdl:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX3oa3GO8tr51i
 yiPxpJDrO/p8PQG7AbCRVDwcIJPSeLa7LF5kJ/+8y6i1tDPOBDRxvxBrm1XAqBKlxf8ZG6R70Nk
 2W3av0odiHh20ZKVkFO8nWMBu84uXEw=
X-Proofpoint-ORIG-GUID: 5_pJ6KZthCHFTrutbiBiidGf-BHQ8FRU
X-Proofpoint-GUID: 5_pJ6KZthCHFTrutbiBiidGf-BHQ8FRU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160054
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:46 AM, Gianfranco Mariotti wrote:
> msm_dp_pm_runtime_suspend() calls disable_irq(dp->irq). When
> msm_dp_hpd_unplug_handle() or msm_dp_bridge_hpd_notify() executes from
> msm_dp_display_irq_thread() (i.e. inside dp->irq's own threaded IRQ
> handler) and drops the last runtime PM reference via
> pm_runtime_put_sync(), runtime suspend runs synchronously on the IRQ
> thread and deadlocks in disable_irq(dp->irq) waiting for the currently
> executing IRQ thread to finish.
> 
> Use asynchronous pm_runtime_put() in msm_dp_hpd_unplug_handle() and
> msm_dp_bridge_hpd_notify().
> 
> Fixes: 3ea2d1c3d154 ("drm/msm/dp: turn link_ready into plugged")
> Fixes: 5043357e75ba ("drm/msm/dp: rework HPD handling")
> Tested-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz> # x1p42100-lenovo-ideacentre-mini
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
> ---
>  drivers/gpu/drm/msm/dp/dp_display.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
> index d522b7d254b4..1b179596d796 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -495,7 +495,7 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
>  			dp->link->sink_count);
>  
>  	if (dp->plugged) {
> -		pm_runtime_put_sync(&pdev->dev);
> +		pm_runtime_put(&pdev->dev);
>  		dp->plugged = false;
>  	}
>  
> @@ -1633,5 +1633,5 @@ void msm_dp_bridge_hpd_notify(struct drm_bridge *bridge,
>  		msm_dp_hpd_unplug_handle(dp);
>  	}

My LLM has the following comments:

The unplug_handle() hunk does nothing. From hpd_notify() the caller
holds its own PM ref, so that put is never the last one. The only
other caller is eDP post_disable, which is process context. Drop it.

The hpd_notify() hunk fixes only half of the problem. The hpd_disable
callback runs before drm_bridge_hpd_disable() takes hpd_mutex, so it
races with the IRQ thread:

 a) The thread is already in hpd_notify() and holds a ref.
    hpd_disable()'s put_sync isn't the last, the thread's final
    put_sync is, so suspend runs in the thread and disable_irq() waits
    on itself. Your patch fixes this one.

 b) hpd_disable() drops the last ref first. Suspend runs and
    disable_irq() waits for the thread. The thread is blocked in
    pm_runtime_resume_and_get() at the top of hpd_notify(), waiting for
    that suspend to finish. ABBA. Your patch doesn't touch this one.

Making the put async papers over (a) and leaves (b). The thing to fix
is the ordering in msm_dp_bridge_hpd_disable(): mask the interrupt,
synchronize_irq() so the thread has finished, and only then drop the
ref. Something like:

	msm_dp_aux_hpd_intr_disable(dp->aux);
	synchronize_irq(dp->irq);
	msm_dp_aux_hpd_disable(dp->aux);
	pm_runtime_put_sync(&msm_dp_display->pdev->dev);

With that, the thread can't be running when suspend starts, and the
async put in hpd_notify() is no longer needed. Check what locks callers
of drm_bridge_hpd_disable() hold. The thread takes connector locks via
the hpd callback, so synchronize_irq() mustn't be called under any of
them.

Konrad
