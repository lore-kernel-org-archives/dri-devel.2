Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C45606A687
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:11:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JWzmxfoV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e3Izb6jO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AE7D210FD46;
	Tue,  8 Dec 2026 17:11:37 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8824410FD4C
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 17:11:25 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8GEpF23971403
 for <dri-devel@lists.freedesktop.org>; Tue, 8 Dec 2026 17:11:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=goKNUqoIzN+8MMUBxZ7r7urh
 Gzepi0ROPSkWKJ5U4Zc=; b=JWzmxfoVXDL8gsTf7/4tdDEEwK3OX7fTCUp2s7/v
 M319id8wBYt8jNmGBhHJJhOYGuxPasc+gS16KMjH/46CFAdnoMhPcI51Seayn6pM
 i5EUkF3s4rt9imj0J+ZAStVjhKFmWUwFySTv4K0HCC3tdcGKT377+XndAdfhh0Nv
 yXRBauuG1HwXsurKDKeh++jUzOtt67k6ZHmgRKULl1EiW1HqTCulmMEUxKUHvVAn
 osCX39YOIdRfVi5wyKi64YCBmnaodlrBkt+fxDfL/UO8IhCqI/ShcmoIbTbnaXoZ
 r4uOh35uV1FSgQwpnIkq3I6cwKcYuqzUFRNXxZzEvQ+9Dw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3na41f-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 17:11:24 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-949b0d322fbso11673985a.3
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 09:11:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796749884; x=1797354684;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=goKNUqoIzN+8MMUBxZ7r7urhGzepi0ROPSkWKJ5U4Zc=;
 b=e3Izb6jOHkfzLj1IE43V/NQPGnupizXU34ShVDVB5BKsSVcby1FR96u/iTomA1rKnX
 aIHRaQTh0cSGzVGQKb587rB0CRGg9FyVk1clDv+5vVp/AE1pFa2iLhWXFGbKmy1j9/wd
 djzWspBtEsFLvMnRJMU3rF70do+RT6zZsDpO6ZIYoP5K5/ZTCXJCyJ7+46DQMq+YPApp
 4yXdPdcMBx0ZIA7HQN4t0LXJdD2SF5uabeyjsyhQ5Uo8zX8P+1l1rpdgKfghfa4Ot7Hm
 eKQ/LBMP0bd6JXwjDT6vPGI2HL081hU5+cMzGpWgTxrUA3YsSFJ2ioA3toyKgWH6y+0a
 RRCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796749884; x=1797354684;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=goKNUqoIzN+8MMUBxZ7r7urhGzepi0ROPSkWKJ5U4Zc=;
 b=twJ+tbbkeS0eH+R7d8v4T+uBZE9CmD/8CCo7Pbzek6xQJvKw2ZLDB1z6GYvsOXtPNz
 qcDQ6fpx+IOX69JFBhs03wdq2v5UZ2LdnIDhFHhmgvzVsK7S8V6HUwDuzxXs5lK2SdfE
 0eSKTNjIYnDzElR8izXJhhhkiK2akUZoeCQG3Tl8QTEdKtVgPO1yuQnjxWucNjAhN6KZ
 vCkdn/TMBdFF4qf3jmscKFXW43I8FsVWiHQqUL8MLBZqMXaORbdqGzdYhPo4rnGGRE/h
 GEfNGIX+TmGQ5qMWUqAm9v+QbUq3acSMUmVXlImSs+Rbs9LxHgK07+rft0sxqAesTmoy
 32Aw==
X-Gm-Message-State: APuU4Z/5oKxfu2WboNcD94OfDOOTlYjUvBtGkye5w7bNXw8n3aImRUn+
 XCw85w+spVdfv8KKV3/fwsf+WVYmC7NPHiM8ZHVo0NLSOd3BZAOkUHexyw+E78qG3hqbVxBzOsV
 KZCQCqFlPtaCM9gkifKZmbTFFYuxJDSki8PbLejs6jToFXm9jrRhnqS+Wm2r1EzFpRJ7+IcE=
X-Gm-Gg: AZFdTZeUMbAUV/MKQWRyLQZtmqNZhDLpUEeNrbpNMP6wvfkaqZdTi+RsOJkEOHTiqwZ
 AFwbar/4v2TfeLIteL7URuAdVdGH+/um9Rbiv+mImCY0ddP1XP8dbiWI6J1WsrEFP9GJsJadqIk
 A448mhnrutWgEl0ypscGnGGg/EIGaVJa9bIusbj9LPSxtA1alGN3XWA2eg3RaLrPtYRKSbyt6fB
 sP83HmfnyhrsEbq5myii0GM9CJ414gHL623XK8p+CUlw0xptinEHYpFPEPwGjkT3YEeLDbuEEJZ
 flDZsMoLSY8W4Cr5i2pjk7XK0VqhLC0ZpIGz6W4gqMG4672Xi/wl/AzwAMsXQOnLPLSj07JhANr
 DlCgMRFmvmRA3qdr0G6ohpzkLe9k1LvJ2o487ZGhTxB3WG4e6QENaaTPK8B3scpjEdEwU3rSsWD
 NNWqCLO7qrhbB70x36XZa8wuLbeKzmbDRFBDPsqCdkysrYgwm0/Cg2xSQQV1Ve
X-Received: by 2002:a05:620a:4155:b0:93e:c12c:f128 with SMTP id
 af79cd13be357-94ac2ea260emr36600585a.67.1796749883803; 
 Tue, 08 Dec 2026 09:11:23 -0800 (PST)
X-Received: by 2002:a05:620a:4155:b0:93e:c12c:f128 with SMTP id
 af79cd13be357-94ac2ea260emr36593285a.67.1796749883113; 
 Tue, 08 Dec 2026 09:11:23 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c3b4619342sm34443e87.67.2026.12.08.09.11.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 09:11:21 -0800 (PST)
Date: Tue, 8 Dec 2026 19:11:20 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 freedreno@lists.freedesktop.org, open list <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] MAINTAINERS: Tweak Adreno GPU file paths
Message-ID: <ff27ozffooz4it3q5zzyerrotbqxt4sxzyvsgr7czgvhy3djnx@kiu676t63cl6>
References: <20261204191323.96492-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204191323.96492-1-robin.clark@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: 1X4TG8JPp5UyLafVf3bR0bgj2tE-1MuW
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b183a3c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=n_wHnXSxzLCoZsUznpAA:9 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MSBTYWx0ZWRfXzWG/KpJ02NWn
 VNZUKf6mz7iVDvteyt66493XApAUKsVApOuLkb3jljeKoiAwmmZ7zwGrIbH2GUYOV6JtncMDezN
 izCGBdvWkE8PMqB1vrcbw7/xGrcgxfs=
X-Proofpoint-GUID: 1X4TG8JPp5UyLafVf3bR0bgj2tE-1MuW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MSBTYWx0ZWRfX3rOYutoDu34w
 c0FL5yyfPalRucYjCBrdX1TXTeBvP9udO1C9XPp0YVLDvzte4iNtcZoHFL0e+oMvcBMiCfhh2rb
 ZfL+BO7Efr92Bp0uAUCvkOxjd4QJ/FYTGWyrqbJSpHIgsmDu30Z7Jvu0NoX5El5zAX+o/q+aPNQ
 4cML5lcFuiJqZeyVCyhjnGDAa8qX9jw262cb3xcX20YNv1m/g1hONo4umDKx8Ny9CzvKhVYwci8
 0lGpSkbVHDpj9Ut8tBKBWKWa3IOznmiMfm7SjXZr7wTdRQSA9XQX6gWyWoI0j6wxhZcmxIsYWif
 SGCjd5M/LOlFIDKLiqmbp4Q2VyqPMCGPG7T98zGsbaxyHQVFXyoIpr96sHwfo/8r9lLgE6l137E
 N1wJXMfoaJhfopKuv5d4flFmzf5O+e7TdhrzLA0oYVfTlfHXFBDEHSIuaT3K3eI/5DT2IzXWGXr
 7fDHaQidB73QnCzC5LA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080061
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

On Fri, Dec 04, 2026 at 11:13:22AM -0800, Rob Clark wrote:
> In particular, include msm_gem*, msm_fence*, and a couple others that
> are GPU related.
> 
> Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
> ---
>  MAINTAINERS | 9 +++++++--
>  1 file changed, 7 insertions(+), 2 deletions(-)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
