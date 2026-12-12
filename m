Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF83606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:19:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WV78fjzw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZMI5t66U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E18F210F152;
	Sat, 12 Dec 2026 23:18:59 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B59710F130
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:32 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCIaRsX069237
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 DaUi1gGE1awzRykKElcj/SQO2Q5y1IaO55cYHJtEY+0=; b=WV78fjzwFvzAupzH
 /bnkTM4OaECsUKsF5EUmNFZHpalf7KhYOvtufiCKZr/F1yPjnihrJfzMYDDmGwoD
 m+Z83S1GnyPd/uhhonXT0yqX4X+XyhkiWsEJonhSdTv2rybOgkKnCII0zwPYVOke
 550NNL6BuQ4xJKyXIK2LQ1WK8CpAR35vKRnQ3Z5D9M9drIdGgmc8haAwZ5/JftzF
 pXFvIDmZbnwEEsoY7FTR2NF6lWdXRPSmbrq3lqxOibmBRb0+x73KrACL7wMtmdDc
 xWBShI5+cU3A//InMlgCqIqEge8OPQiQvcp+lciW2ICMCElj3hsrg/XcXHknt1/F
 1DT+qA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhksm5k-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:31 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-5364f562140so36111781cf.0
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 15:18:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797117511; x=1797722311;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=DaUi1gGE1awzRykKElcj/SQO2Q5y1IaO55cYHJtEY+0=;
 b=ZMI5t66UjWRUvE0R3ZarB9+0FVJTRfWxtNRxvWAleNGlZP/+1q7cO5j3Edgi5/hUHv
 Fxqi4y5V8mURhpsVUu0klUty9SBg7jzFXN+qPRGJXJ2HAmetsFCYPEdKaUg9ePjB+4ei
 XOW3czVovoHtD/ssqruP4RIcE40zhI9FTj6Uc5Yte/mKKCs8+U27/YpgjgEwzHKzwRLT
 cY8jN/Btu5qwGUcSOp4GuUZgxBfnfAoJLfpAxelhVEIf8EYhFc51HmcDqJ7GKRdG2DEa
 I573l3KH3VXm+hisY4aDgLt0f7BZOp3x2WNq9/6QThD/F+H34eES0RZJVE636pncBUic
 GX8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797117511; x=1797722311;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DaUi1gGE1awzRykKElcj/SQO2Q5y1IaO55cYHJtEY+0=;
 b=b+UvCoD2W2T6q4c1dsu6H3c3uMe7hxGQniewfkjCfFXuBOv6Lhv2t5Pbo9DIpsNGCc
 hKRrQXxA95NigUwEF65llAeJ2c6dnn6Q7rSMGl7+aBb/psvVuHcsKRf8NLl03pin4w44
 /zAJI8T5T8ZTp4GfqiIZfYlGsofBxf05p5rhUZv1MfAhTpJ/0xYQ/p6vY8UQ3QgVWyVj
 tuRoB61Y99FyQorls0GcPtDAQdKfCveepGwGYQa05y3XB00fMK41QXNrpL/enZ72eyn7
 z+fbBVR8S4cj18gFiNj8uTwfEDy+nnwBVDpC33H2RD5zX54wTnLtGIPDyINlsLsMZTza
 yN3A==
X-Gm-Message-State: APuU4Z+6BvtQAiL4hNyEYwVemUsQ2094JQBAII6dHl5z8fMmEDoYJM3r
 hzNg7PHPQkYCsn7OTmpDpty9IOOZmwl9KWq/b6Ty4bLUrQdp2anKLKV4i0n+Okn8afW9zpLWxP/
 4gbcJiyBmw3i5hdSFLQfs6l0eXQsoecQYCRfe73I/uVXFoyrpLgqzN/beIv0Hao0GZP5zKbJ7T2
 1NR5w=
X-Gm-Gg: AZFdTZfULYP/kapmFNHts03JUZFB9zxNHKFZVTzMNX4moJDIG0PYKEIm5tFdGQHD1GM
 5N144O34IYSrldrqJ/z3YgAw+jH90gdnKLu0EOKl+3Qi67+O6aSJkfzKxDAYrcfoafjOuiLAVUf
 jKSc5xF+3XvlI6mE2eZODz5rSB8DD6IqCVdUhNEnBgc7HIGk6Hg+avk/ueEIbZLI59f26DyRzuH
 Pz9yj/l86DbbY4x5fERyRnVJrPrFHYL6cC+Hr5PCqKP0SMjdzvOyKckQv+zOQL7+r4zyMDhD7Rk
 mMd2iNKl+Qd/UJSJuqo2IgfchrFekytnrx7P3s2rtu4npXt9JP41AP4GoTDnF1kKvNsWOgZx4mv
 GeAtk1hc+rJD14TkCLbPXXcDRyhAVu7xNiOA68n0TRY6cis+74iIlrlIZ4FII/CTfpP2LVMzp16
 ZCQp2zTt+gocv6jtuvCrSSPvqeLP4cjiAOCxawMxPRuS+9TH1uaCzr1qxX2AJsag==
X-Received: by 2002:a05:622a:488b:b0:55e:6256:245f with SMTP id
 d75a77b69052e-55ea6b1e119mr57365651cf.16.1797117510759; 
 Sat, 12 Dec 2026 15:18:30 -0800 (PST)
X-Received: by 2002:a05:622a:488b:b0:55e:6256:245f with SMTP id
 d75a77b69052e-55ea6b1e119mr57365451cf.16.1797117510339; 
 Sat, 12 Dec 2026 15:18:30 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 15:18:27 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: freedreno@lists.freedesktop.org, Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>
Subject: Re: [PATCH] drm/msm/dpu: reject undersized gamma LUT blobs
Date: Sun, 13 Dec 2026 01:17:45 +0200
Message-ID: <179711279337.3092400.5107651368602824248.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261013020425.408928-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261013020425.408928-1-xiaqinghuan@mail.ustc.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX5DJEzJcqkTHr
 g/pfYoXfNYfNJ604ziehDmI7iTJi9Jp8Ud0OyyBjUbwrWDjtkwT8METGYO1eUbD39+PzgQNxJmJ
 Nh7KPSkHOwGaJlB89RJvdtqEDFU7aGk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX9r5qhfSqMLQC
 yGqB9laYYhdk+5cW2ACWODwOqozbPcNKLP0CyGEYxohR6TGcunPwOBp3s/jXv107N8eWq5MjvPZ
 JmKuYlU5lVMWHZ+Xd1Ysf2EtS6J8nhHdp7TC7yg8I+DFspELJSNXA4t95Af7L51Vx+oGEAAXGki
 eNW028wyvZXan9vSZ/PHsCnCEQ9x2RjWBTyU5myb4lne1dJudgXfrgsRCp1oo/KfnTv73uxwjeG
 1GtWNGW1LeZyJOg8Ibgn6MrnN5n784aARQeqeAMyv/AVF+udAOvKhkeiYoyhsyAQszsQXY3FNWF
 BM8LFDOKZXPKLK3BlijxEz2gdkd+0f0LgfeyshFiJS/6QXHm2k3JzofTW4hwuPf2E72C+RzVkwJ
 586Za/7KFWwJnC0BSnGB2jKWrCdQ+p1BBusc0Pr20dEB1A8lpBf6WS28S7QJpdC2uSiSAPPC7wC
 jj8gxVJuP1NN0pjj23g==
X-Proofpoint-GUID: 6xHJ7oQYBqVBX3EMIZkF0pypUczYC7uD
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1dd647 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=e5mUnYsNAAAA:8
 a=uC4CzbnySB_1YLyXgv4A:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: 6xHJ7oQYBqVBX3EMIZkF0pypUczYC7uD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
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

On Tue, 13 Oct 2026 10:04:25 +0800, Qianhui Xu wrote:
> _dpu_crtc_get_gc_lut() packs DPU_GAMMA_LUT_SIZE entries of the
> user-provided LUT unconditionally:
> 
> 	for (i = 0; i < PGC_TBL_LEN; i++) {
> 		val_even = drm_color_lut_extract(lut[i * 2].green, 10);
> 		...
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dpu: reject undersized gamma LUT blobs
      https://gitlab.freedesktop.org/lumag/msm/-/commit/85ed774d54ab

Best regards,
-- 
With best wishes
Dmitry


