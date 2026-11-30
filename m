Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E5A606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:55:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kQ2Vxafb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g37otAEZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 891A510EE13;
	Mon, 30 Nov 2026 09:55:10 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C376F10EE06
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 09:54:58 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU9XeDB3935037
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 09:54:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 YlkLjUhCnUlg+F5WdlEwW9ekWTfRlYKvK5Eta+RsH58=; b=kQ2Vxafb8smuAYKJ
 Z0PtSWbM9Y8PCrjHdNwSr5wVEzTceb7K+Ih+dmV13hdNmeOlhnBizO4Hxk+psOr0
 9Pp1FPAFhLjOJSrCrrpTVcvny6RVkuu+g8ccNZJ6Gj19s4eRukSZdbsqSJgovNqq
 UQCjRUDJGj5QRm9Vx6Ke/PqOpr9jjv1u3PAzAW5k3QZM8MgnodzYA4YFq4gajyXy
 1nc8q16ecRzUliGUK3BrVJOjSoflWOyEsdj7b58LaaRTHcGV9pC/HiTNIeuvyGxD
 jyvWQwxNoCP+rzuRs4CWQ+O/JWXvZxiPeVdO57uRVPn7S9W+Ajqr1b/l3BMZudTt
 F15/3Q==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyj6yy-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 09:54:57 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-341eff9e381so15055140eec.1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 01:54:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796032497; x=1796637297;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=YlkLjUhCnUlg+F5WdlEwW9ekWTfRlYKvK5Eta+RsH58=;
 b=g37otAEZHfYpnR0NJqN3DKzEwkk2CHnc4WYTVbvByCBwpqyL7M08dxZ47Rw1HX+ucn
 4ZimRsMwCXK4f8p3Os44aJ2LVIfkTpJi+k/9NrMA1jUQAM2M4ugukwaCnQpkUUUWh/SY
 jzick2gzjp0I0oBmleaoydwzffQDZKmJZIWFeFTSjTlSMqXL3S9Owr81UULbAnW/pWho
 UZFRf8iNYCKS5pcNeZBvYrofWRqTHTKRfRr6o6wPrx7wHIPspT06f7QmonQqTI8ljOJa
 qJo2xAvIFYk2NdCzQY4+EOQcaz5lHgUXgDHpXRvrV0ab/Di8JZ+tfbvOGFx2WuXO35NR
 WHRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796032497; x=1796637297;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=YlkLjUhCnUlg+F5WdlEwW9ekWTfRlYKvK5Eta+RsH58=;
 b=lkSxaImVas2segrT/MRkX8BLKP2kREgiAqgWnTuRb2pElMEU4xNeppUXzFt6+fqNyF
 6MNgh3EQwq+I+CrSidTtNetQXj/W4o1/tNbwGtkAeJU/3Fs9jNHx/jw4BJd7OOApEAQo
 8xdM/kp1jNR7gFvicHwF6r4Prps+OeKXxJFPGYsVl4jEMGhR+iEdOB/TMOVOIvNFkUDj
 OfuFa3dIf7oL0e8UMGalwm3q9xT98+JjP4W49WSJLtSsz/DBfH8lyZ7fIOkm7iu+clnY
 0/Xrt8ldyy0DjK4CYDnRA9nHB3EyNjPBMeWFxfAZ+J3QFGCt6heGZvMShJ/aOPh0bWCM
 VUKQ==
X-Gm-Message-State: APuU4Z8mM3gnKrtUK9GAeEDRzCW/dNqxIDqJ909N0bytQ5pt5XTdIutb
 BYiIzB8Gr5vKD0AsigV4iyrmYwtJoASX43TQpRafrM0AjBKX7/RBBovk/D1f7Xu5X9CrhtJapLW
 vEK6ATzlL96HxX2YrrlCEvG4IbvNqKLjwtjfj80RnOlvAWBRcyyaSlU20bi/Gfdf9rH1KEZWAIV
 fgifc=
X-Gm-Gg: AZFdTZdsuspOZEFGMxYf1w1um9c+MrFU6b3v5z/IE7Jih8qoijs6Euo6TzOBijupsTl
 Okr01a1SUhnvqw1bDCcO5ok6gSGxLB2yeVrBi+B/Z9kuTIPNsfrrcLn35mRs/DAoMjOivAoi1cZ
 wnL+xRXw6Ggh0HSWfJHqbTxzvbh2B6oCN3vzbEybjUXXnFpiyVXCJqMHQIJ8a/FYDRy/kGt8mc5
 9AkUyGL7CDFd6WFQvrHfCBf8Zoc0gitPA3d1OFAvtIf4+SAEhCxxsQpei33A93ds0H+ae6o8l9L
 sNVvtsgulKtXIGVvmUEjrTg7ZSEsjlMIJlW9Q1Bbi/+6RYCSm/RUIIbC32JtX1G3ZUFnPXEtoEE
 wiZ2vWallDEqY0qaxM+hhzOF4kkMGUvcGIk2m2+F2xix4HvXihQkyHu8wgqp601fsBQHRVvSzRE
 TDEoQNmh04wUSQo7J4t89LbaBqNWDdyw==
X-Received: by 2002:a05:7300:601e:b0:376:6aea:ab with SMTP id
 5a478bee46e88-3856c5b58e2mr33664832eec.3.1796032496701; 
 Mon, 30 Nov 2026 01:54:56 -0800 (PST)
X-Received: by 2002:a05:7300:601e:b0:376:6aea:ab with SMTP id
 5a478bee46e88-3856c5b58e2mr33664812eec.3.1796032496238; 
 Mon, 30 Nov 2026 01:54:56 -0800 (PST)
Received: from YUANJIEY2.ap.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38566cd40c5sm120069491eec.10.2026.11.30.01.54.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 01:54:55 -0800 (PST)
Date: Mon, 30 Nov 2026 17:54:51 +0800
From: yuanjiey <yuanjie.yang@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Subject: Re: [PATCH 2/9] drm/msm/dp: don't depopulate the eDP AUX bus on
 component unbind
Message-ID: <aw1H6y5sBSYNLKpV@YUANJIEY2.ap.qualcomm.com>
References: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
 <20261130-dpu_unbind_rebind_display-v1-2-c335387de1bb@oss.qualcomm.com>
 <sashiko-outbox-240554@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-240554@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX5j9hpx52luHb
 WWA3ZOTBRDFXUqypx7odA2baV1/burzr/iUSXOHgGoWBH7upaMBhZIUt5VHyxasoWwvlQW+/fpK
 56sH6gzv5r3kFYfVGNsRYYmm6gaOkgmzfsTZDUYQ3HWmYloyFBgKAQYYaq+NJEWoifWktXYaXfD
 pNf7emIJEECyKRDBuRv77CBre9shIJ1gC3dxnbXY/Ij7swoZWVSHFaECThekNRv5q5mV93KZPbK
 wf3O6zKUSrYXTMLvzMHmYqRN71To+S0b6OwqFjU04uWasbt91a9ItGByPYjtRNkywKE7YNJFtT9
 QrVwKs+tgU2hUnCakBn/r+MGMGSMv+lD1qz+kPmS5o9bt2pDGl5Y3nvcOMuWPmUIpwykBxbX6/L
 UH4/hOvdtiM4j2fAAP8hdGF/3hIC5MKc+8uKRdMU9fsYC4jVOMjqvTZC2koKgkVWVaNuHgCuJRn
 FwqaySejJy/JKnacoxw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfXxZx/CX+5vjsl
 9wf088emnVJ5Uj6fy33yOV+Zhs/Ch3Yv4kPIwkx6z+9t3Z6gMkWf47m1GmldEGfZTakL1e/rq1Z
 tx3GvOjlY/xGLhaz+xFcYiLupEjTC4g=
X-Proofpoint-ORIG-GUID: Yp5DiyORv1R5LQypo9NezhrSY-azBrMF
X-Proofpoint-GUID: Yp5DiyORv1R5LQypo9NezhrSY-azBrMF
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d47f1 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=8nJEP1OIZ-IA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=TIWTH00guw6TKiPFQyUA:9
 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10 a=PxkB5W3o20Ba91AHUih5:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 07:09:11AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] drm/msm/dp: use-after-free of dp->aux after
>   msm_dp_display_remove()
> --
> 
> commit ffc44dc305e10f09be11226df97e5b2a91916044
> Author: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> 
> drm/msm/dp: don't depopulate the eDP AUX bus on component unbind
> 
> This commit stops calling of_dp_aux_depopulate_bus() in
> msm_dp_display_unbind() so that eDP AUX bus teardown is left to the devm
> action registered at probe time.
> 
> > diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
> > index c0c150e2c5758..895174e047312 100644
> > --- a/drivers/gpu/drm/msm/dp/dp_display.c
> > +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> > @@ -239,8 +239,6 @@ static void msm_dp_display_unbind(struct device *dev, struct device *master,
> >  	struct msm_dp_display_private *dp = dev_get_dp_display_private(dev);
> >  	struct msm_drm_private *priv = dev_get_drvdata(master);
> >  
> > -	of_dp_aux_depopulate_bus(dp->aux);
> > -
> >  	msm_dp_aux_unregister(dp->aux);
> >  	dp->drm_dev = NULL;
> >  	dp->aux->drm_dev = NULL;
> 
> [Severity: High]
> Does deferring AUX bus depopulation to the devm action cause a
> use-after-free of dp->aux during msm_dp_display_remove()?
> 
> When the platform device is removed, msm_dp_display_remove() runs before
> devres_release_all():
> 
> drivers/gpu/drm/msm/dp/dp_display.c:msm_dp_display_remove() {
> 	struct msm_dp_display_private *dp = dev_get_dp_display_private(&pdev->dev);
> 
> 	component_del(&pdev->dev, &msm_dp_display_comp_ops);
> 	msm_dp_display_deinit_sub_modules(dp);
> 	platform_set_drvdata(pdev, NULL);
> }
> 
> msm_dp_display_deinit_sub_modules() calls msm_dp_aux_put(dp->aux), which
> destroys aux->mutex and calls devm_kfree(aux->dev, aux).  When
> devres_release_all() then runs the devm_of_dp_aux_populate_bus() cleanup
> action, of_dp_aux_depopulate_bus_void(dp->aux) dereferences aux->dev from
> the already-freed dp->aux and tears down the child AUX endpoint device
> after dp->aux and aux->mutex have been destroyed.
I mentioned this issue in the cover letter. this can be reproduce by
rmmod msm. will fix in other patch.

Thanks,
Yuanjie

> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com?part=2
