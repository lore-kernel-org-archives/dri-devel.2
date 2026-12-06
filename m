Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 685F4606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 01:14:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B1LEYk1T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ghjgDwC6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C236310E33B;
	Sun,  6 Dec 2026 01:13:50 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4099310E31A
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 01:13:29 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B5Na8US1346506
 for <dri-devel@lists.freedesktop.org>; Sun, 6 Dec 2026 01:13:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 NUarZYo9g4rNwKu7d0glbt8+qtMarf32EzxdqGyRvsc=; b=B1LEYk1TXlCdYfMS
 BoqRgM7n7zc9o6EJs/UWL2ha062WBB8pxoC9MONt5N1BmVuE3AnHfP5bc+67BpZo
 8TeGjO2knSN2fXL67csRRUNPRNMZ96c8Nnq3XGCWsKI94SbVqAcfypGWvcpUQNIy
 PZcn+UwTklrIisSTjKP/Th5XKWRqusw7IX7dTasfm2UvhImR2Skc4joqUpqBMw6a
 2ErwWAEvAaRnfyhna6mbP/eizkmICW0tYzKwJO5/0WIdMZoMIbl8sSu4U9aVyBnR
 h4579WlAm13IPNJjE3D0eMSb/0dQ4sCypxQ/rt1rCwZt3gakIb5sbDA0+i62SuH2
 t24E0g==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com
 [74.125.224.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshjfbe-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 01:13:28 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id
 956f58d0204a3-67be24704b9so3545863d50.1
 for <dri-devel@lists.freedesktop.org>; Sat, 05 Dec 2026 17:13:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796519608; x=1797124408;
 darn=lists.freedesktop.org; 
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=NUarZYo9g4rNwKu7d0glbt8+qtMarf32EzxdqGyRvsc=;
 b=ghjgDwC6d4znJOKoGJhff/779IK0vilRXj3TsvDHskzjKPr0P/g9XLOmIRg1p5tX8b
 ReRstxQUuxhMRLaNb1Cj99r7qHm8GajDWihjLu2pCLUusOdVJ7bbMb3Jwt//X2ItSH1A
 YFWal4vHYNKxhdKCo6ouPUo4vcNZWSwxX2zSTUye87RA+BM3AdZs33u+JsWv1O30/yeP
 gGwZkTplTAG1En0jLif4+Lfxt9fh24jY7DAItbQjDLXq16kADhfU10DSgMtrGK9Aqj+r
 Lz0QrMD+leKM+DH32GZJKISYGebwHjzz7dp49KoBmcuGiLpbDb5eOve0/NdvtQhpmdnl
 vmEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796519608; x=1797124408;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NUarZYo9g4rNwKu7d0glbt8+qtMarf32EzxdqGyRvsc=;
 b=vpDl2Bgd5NBRCtxSDvf/DqVq7SCS1AbWPHRJFDfUKABi7hPZdvQ1gY2GJYMMK7TvW5
 Nn1oo0VGTsrs2Tb+nwXdqW0YjHoGxkKXMNCIsrrGRENcCoEStUOJ7nIDto6Jvrndn/YI
 XGDyDDEPr0EQB/DB/WmjJBeI91iSVkmuWjPxOKpziGNjQMALjIYy9gf9CjGWkkisigU6
 /hhuXO6o6WLn9+/FSMsbTwXjW6C+P/oztMTVQEuEb+Um2tDIMq0iodwIbnoSAzDd08hX
 a7U+6a5ktisxXmJr9YctZxXE/oR4jUHpCp1XeUHrcD7A64LAY1IWQfbfyTOQLXgamb4W
 VrQQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFFDPSeoaQRzuu4JH6v8o43prcQyGnw1axhxysp7sAixGXS4hOj+xf0Wocfdd9gLzqiGjzLs1vE+uE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHkh6H7kxnLS35aAixb7aSHVUTrQP9fPIMjtOAIEGeslzp87qUB
 0hpsJQDUc/q7TzXsVwCGWWMrJHgGDXgQ8IU520KBgieANICoGrc9zyBdtvJ65Bi+tRadxIyrTo7
 ZRMMxRW5ZdIp0pa/+GcHNCFFYBKR5hw198m9yFUzz42biTVm+ajr0dlNBFb49IeBiurlI14sL1Y
 t04K5xgt5x
X-Gm-Gg: AZFdTZdx4KSO3h6N2NOQt58R2hRs2kO1WVc+xIsMHoSDIqcBve3wtstVLzf0WQPDyDt
 4nNLTrxMm83LCsG2mWzGfXk713Hs59U7TuiYjunSt6UngrCAtNnSpl2FmF/b/nrqOqJU4M4sA6Q
 k/GsmwYYj+F+mVewMrLOG6Ibc8bVZmIim9H80Q6GfHNzndssV+scnyqafZ/d88FWJWcwFZktY5y
 uDtdBQ4+GXZcJ1diHcXr2ks5putH5ovgmL2tCrq+CCvaAY3wCKV2ooAH/kDzzlBc1kSPeVUhtAy
 UA7o90KOLYxZK9t8QuBC2eiarCwkqPGu8DnvSxBlPqsPt4QxnC9Y7x2rJqruMSXEQeWkzwmMBKp
 LDmMLbPT5r/kPHqww/oE4NKcsqORcmGG65IATnnVfJRTc5nZmBklMw0LZO/3DZBSqPG8Efe2hIo
 rhYkWlcEvf4Q==
X-Received: by 2002:a05:690e:a44:b0:67c:6d5c:1a1 with SMTP id
 956f58d0204a3-67f6ec641a0mr2354649d50.22.1796519607451; 
 Sat, 05 Dec 2026 17:13:27 -0800 (PST)
X-Received: by 2002:a05:690e:a44:b0:67c:6d5c:1a1 with SMTP id
 956f58d0204a3-67f6ec641a0mr2354639d50.22.1796519606846; 
 Sat, 05 Dec 2026 17:13:26 -0800 (PST)
Received: from localhost ([120.244.9.50]) by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-67f0cd0779asm2672253d50.13.2026.12.05.17.13.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 17:13:26 -0800 (PST)
Date: Sat, 05 Dec 2026 20:13:22 -0500
Message-ID: <03d3e9a6b433be6efdc0ed8841c03574.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Ian Rogers <irogers@google.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>
Subject: Re: [PATCH v2] drm/msm/dp: Return MODE_ERROR in dp_display and drop
 dead eDP check
In-Reply-To: <20261201174206.1431879-1-irogers@google.com>
References: <20261201174206.1431879-1-irogers@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAwNCBTYWx0ZWRfX0gPdO2Cifd1Q
 FYz3lKE731Yp2EIRXpg2syW1wZImou5lL16WUGhPkci0x2vQ+5dwIMeitWaCdN59Ki4sHi526ys
 t/MoNbY6aL/CR1ZwyApAaF4gkASP86M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAwNCBTYWx0ZWRfXwPHHMLRbCI6F
 CXP+7VNt4ZHTaFpjGZlPGT1Bp+F0bYLRQWKmChwWsPM+I0NPRUFdauJI1h6q2QAvxy85jy7yp4A
 oR2BagPIritzQ4pC6frAhJpqE1D9jdxXtE20pmFrz/gdFPStezA2n5iAW7xm3/oa2RlYLtl7APn
 HLBP3W2XgSHVJvDi2bjJtz+o7JlIppoLasbuWOsrkCvADSeS2TqIs+TxgnJytfKDppiawCQMj7s
 JBIrezaYF+uqrUZk+4Rvh/c9HeRuEmY5C8bG+98zhhBJjvdKyrj/8koUyx7qUyFU66mlI0alGT7
 avJBSxoLmczu5LRIPjg5fpO3W2IJtX336cPVagmpnQiThTZ+PG5I/nVntv0AxJpMrC7/4holCGz
 in2NSPYxyt8hk3JWR/SSaBWl3PY3GZz+6oJxNzXZI2ExaC/nSBOK7DLyU5C66zTSg/eMdvA0BM5
 1RgGyhtXEnfgnokSHiQ==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b14b6b8 cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=38Z97H8LnFdPCfNg/9Oelg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=1XWaLZrsAAAA:8 a=EUspDBNiAAAA:8 a=LJKu8t2rbkKdDDFMqM8A:9 a=QEXdDO2ut3YA:10
 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-ORIG-GUID: A8fDBcH-u7z-oAQsqvxsbSKciznJC5sa
X-Proofpoint-GUID: A8fDBcH-u7z-oAQsqvxsbSKciznJC5sa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060004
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ian,

On Tue, 1 Dec 2026 09:42:06 -0800, Ian Rogers wrote:
> msm_dp_display_mode_valid() and msm_edp_bridge_mode_valid() return
> enum drm_mode_status, yet both returned -EINVAL (-22) on an invalid
> parameter check for !dp || !mode_pclk_khz || !dp->connector.
>
> Today neither check can trigger because drm_mode_validate_basic()
> rejects mode->clock == 0 before bridge .mode_valid() runs, and dp and
> dp->connector are initialized before mode validation. Keep the guard in
> the shared msm_dp_display_mode_valid() helper but return MODE_ERROR
> instead of -EINVAL, and drop the unreachable check from the static
> msm_edp_bridge_mode_valid() callback.
>
> Found with Clang's -Wassign-enum on an x86_64 allyesconfig build; Gemini
> helped analyze the callers and prepare the patch and commit message.
> Compile-tested on dp_display.o and dp_drm.o with LLVM=1 W=1 (-Werror)
> and -Wassign-enum; not runtime-tested because Qualcomm Snapdragon
> DP/eDP hardware is not available.
>
> Signed-off-by: Ian Rogers <irogers@google.com>

Reviewed-by: Guodong Xu <guodong.xu@oss.qualcomm.com>

Guodong
