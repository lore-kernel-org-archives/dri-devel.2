Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3819F606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 10:12:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OTK9cX0z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lhmn0qna
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9FC4F10E265;
	Mon, 21 Dec 2026 10:12:32 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 66EC810E359
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 10:12:21 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL9nvT6804825
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 10:12:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 NXp6eA1ysiivdDl4AdNVZIeuHR+6+ta8xEd5ibeVEtg=; b=OTK9cX0zXbgpCzbw
 VyCf8DfBgewigC5pgUl0VdsOIJrWwv9kzDA1iBYLalzTuLuu5Vn07K/ns0GjPIe0
 hHXrSOL3zii92hqLwEmsjcw8cjfaQ88unL26ATUKzUhiYFVC4rtoSWhF1R18pInW
 S7p9N8Fk5iAsGcQsWx/y3ojrv29ZfB+NcjMpTtHjyTpNMmRiQN35xSYYfrfVRTZx
 mchLRq4BlvTmsYTAkt47Q3R3JMABIRpH1ePYqidxt0SyeRDENQn/BL9p2f0kVo2w
 dDSqevdmGDDs3GMIS5w5CvYyclEzjyXKvfdKz80Z107TBOGPwk8RJLV5ONoZeW1j
 7vjogw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rgqq0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 10:12:20 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-38ab6e9c69bso2202096eec.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 02:12:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797847940; x=1798452740;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=NXp6eA1ysiivdDl4AdNVZIeuHR+6+ta8xEd5ibeVEtg=;
 b=Lhmn0qnaMHW/v8j8rlykZ7ctnmXYqUsVYLYZn/v7/dGo2v9stTAcFQ59lsFc1QI3on
 hyEylAFVWc4rl0Panpz0Wx8C4njFWXfQIf9uQffSQhCqFR6pB2vNv6sjJGB9XzC8BkGw
 AsHQibAiN46nulbvhtkXxVHOzA8G4dv3BKCXIWGJNMcdnu3yv1fjGPwc4/iX5QwPvcas
 Vv6JeQqeS/SyEHDEo3doEa8iCcZVy/BJHAKN9xEnzFRJmArlwQ2lnMBsN/ZAq/9i8AL8
 jWa0GgQFeuYO/tjkRvaxCV+owvVQxdrrCydsAMGkT45MhxWefi+XPQlK5jg4HBiM5v/T
 Fckw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797847940; x=1798452740;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=NXp6eA1ysiivdDl4AdNVZIeuHR+6+ta8xEd5ibeVEtg=;
 b=zNydcl8MlmBOe4ggdc02MqUTpfcRN/4ZdWICRe9FCKMWwwbACYUjNRr2vYCYedBQC6
 XgS+ToDTJI1PFlibTYCCUpkYZ89BVJ312aHROmXigPrV065ZbdtH5jxfwq79mdQs8mp7
 xXM5oMA0PIkYwTFCqABWjOxm3zPpn2XLv2mj5Orn6kqBDAkbMeiHSTFtUMZ7ND1BPKh8
 T+S9PejLSieE5V7bNlrLSzFh/d0RHV64EzmUUoKj+CmWR9iYtihK+BvfkyFnQdt7lham
 xKr7/YoA+rcFBd2+Vn8rZi4QyL4vQHcBC9gIw4ZpDK5h1a3fkyWnCtrA5ZXbda3byLgW
 BFuw==
X-Gm-Message-State: AB4q+uFEaO2CCWhtWmoayNM/Us0d0Oo8fdoL02xR1SN2TOb6tJmZ5yGJ
 jYBWyAxOez3kkhV5ZJDjDDUMfnE/eNBv79FzUD3JFLsiqqM6PebXK6R8E2DHSPo8+i6cXrrL8Ri
 QdVPSTvHjeJ8Xg5Ml+Xg+f8E03usykSCkVWBtgtBQzkJKJZ4tRRrvaAzT2iIIcQpzuPjk9VE=
X-Gm-Gg: AZFdTZePQb+fEerY8hq7I54aoJ+Yc748bluRWhTOPQSr/aYzj/RhC3CuJJwl7BbrFWg
 M2/CicuNNGDX3gV209+ZX/3HYqr8y2ayBoVmvmTN2i0OWrzT0940pe6ronQDfUHA618hnNbYSpD
 c0bv4iFnyWfPOyIZJhXJl+WLgyLII5GPkJKtdxdUUBYCSurw+3mdaQ1ErJxj2LCPOha4PAtQsRu
 In7havRHSES1ryVAeok+bKhUoq4wDHztQnQWtSKLmC/lcciKiOxaMiyb0ArNoNxEoqRVs/BiQMt
 4ySsyS0i3OAxCcRpnWEcCoHraq4NG3B2M1g7wEvV/cVaabxflEbiCgcGFAz7JlAH8JP1c5Cp3rg
 +uTl40+Cmk9edJfcrlcRY1t9mAnp7bOhqsKcF5O6UFvtv0kV9KbGSPVwXcrebx3sYpZieNaAqKc
 Dc12QnZrP4wb70BKFKPHjDzf1op7I1n/lBlzxSMFrA
X-Received: by 2002:a05:7300:b54b:b0:38a:468a:3b4e with SMTP id
 5a478bee46e88-38a9cfe8bedmr10104226eec.9.1797847939796; 
 Mon, 21 Dec 2026 02:12:19 -0800 (PST)
X-Received: by 2002:a05:7300:b54b:b0:38a:468a:3b4e with SMTP id
 5a478bee46e88-38a9cfe8bedmr10104189eec.9.1797847939062; 
 Mon, 21 Dec 2026 02:12:19 -0800 (PST)
Received: from YUANJIEY2.ap.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3376d4sm24635091eec.13.2026.12.21.02.12.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 02:12:18 -0800 (PST)
Date: Mon, 21 Dec 2026 18:12:14 +0800
From: yuanjiey <yuanjie.yang@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v3 2/9] drm/msm/dp: free the audio structure with devres
 only
Message-ID: <ayj7fgPfP3xwOavj@YUANJIEY2.ap.qualcomm.com>
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
 <20261221-dpu_unbind_rebind_display-v3-2-edc3853202f8@oss.qualcomm.com>
 <sashiko-outbox-281333@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-281333@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXzG7yiEqdj0g3
 GeTRUIPmLOCgTpKFQhM4kGYxIioliKL3VkYWz+SPXgkiE/uzcvFwwFGl3hlPnBTizjTBroEbzh4
 PZ6oHELTGvv6oEVOAlUGT1ZOBYelVCH0E9UFGPka0nCz4lVWKeWp71jCD9Y0aRmCHvbAqJTNXL1
 01dC5/bH20KDlmuQH0RAMaVtopO4irSWcpGzDZ/qg9HfXWFRagyGuEKRINn7MMDyQF0PaWjUXu/
 G+6EcqosR5vBDJ/01j9sin1Z0QjUrj6rauyuHaZg+YZgNeC+Eba0Sj+rPopLKdpyr9JnYhZaNza
 8iYUviXu/brRYzFmT3xH8sOQcJ8BtaUI6XFdTVyq00ksQA0wV1q4zh6jlRgjTNuCpZRuPATX0pb
 pq9JNfzx03IYeIwxi2daGPmuTF/9R/r6Z7z0V1ebVzr9SVIg/nDi0EGLq4bYEE3KI2ItZcVgE12
 xin/Mkniw4JE0Jbsq3Q==
X-Proofpoint-GUID: c2GpRrysJF22SQSO_tFOhzs5bA7_elnG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX3MZ+vNmDXHTa
 VqsplxfOnMHhNaMAkfdzXCcOpyXrBIymWBNaYFcD/kYzmyYum5j5qls5DIrcKj5DHuL57ImVLBi
 KLmXINo8WyH7fNvbBpiSo7eVJ51ZKuU=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b28fb84 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=3YAKSP8w-xmtrLX-mwkA:9
 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10 a=PxkB5W3o20Ba91AHUih5:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: c2GpRrysJF22SQSO_tFOhzs5bA7_elnG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 09:23:33AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/msm/dp: unused write-only pdev field in struct
>   msm_dp_audio_private
> --
> 
> commit 7c9dd57db3c345e145cb30e7b815c70083182d8f
> Author: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> 
> drm/msm/dp: free the audio structure with devres only
> 
> This commit removes msm_dp_audio_put() and
> msm_dp_display_deinit_sub_modules() so that the devres-allocated
> msm_dp_audio_private structure is released by devres alone.
> 
> > diff --git a/drivers/gpu/drm/msm/dp/dp_audio.c b/drivers/gpu/drm/msm/dp/dp_audio.c
> > index 4828b4399aaa4..16bcb2407d399 100644
> > --- a/drivers/gpu/drm/msm/dp/dp_audio.c
> > +++ b/drivers/gpu/drm/msm/dp/dp_audio.c
> > @@ -363,15 +363,3 @@ struct msm_dp_audio *msm_dp_audio_get(struct platform_device *pdev,
> >  error:
> >  	return ERR_PTR(rc);
> >  }
> > -
> > -void msm_dp_audio_put(struct msm_dp_audio *msm_dp_audio)
> > -{
> > -	struct msm_dp_audio_private *audio;
> > -
> > -	if (!msm_dp_audio)
> > -		return;
> > -
> > -	audio = container_of(msm_dp_audio, struct msm_dp_audio_private, msm_dp_audio);
> > -
> > -	devm_kfree(&audio->pdev->dev, audio);
> > -}
> 
> [Severity: Low]
> Can struct msm_dp_audio_private drop its pdev field now?
> 
> msm_dp_audio_put() was the only reader of audio->pdev.  With it gone,
> msm_dp_audio_get() still stores audio->pdev = pdev, leaving a write-only
> pointer field in struct msm_dp_audio_private.

look like nobody will use this audio->pdev here when delete msm_dp_audio_put.

Thanks,
Yuanjie

> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com?part=2
