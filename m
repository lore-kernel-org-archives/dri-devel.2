Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ECDE606A31D
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:18:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JCDMeS94;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=enH+4sNQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A4AD10F14C;
	Sat, 12 Dec 2026 23:18:39 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 443C010F132
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:12 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCIaXfR4138330
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 7UeRCKdory1HQbzOqtu41LKzJWlYdHw2ehrsZvbEkUo=; b=JCDMeS94fqOSGBK2
 cmhWOAmW9SIQdrn1zleL0y7HnoY9Kws6rDcukOgJdmjihmvjymHpEvemm+m6N0yl
 lYVCOAmbJPAmx3Fv97TwbOXYUs7S5829PR5bgul811LSXlmRrELBa1D66cl2UZXo
 BbAbjwerFcQQRIchCuo4JanolzDe//13b1fyzq23n7HucwSaT5kBp8GiIp4IKLF0
 WeVE7IJ/uQoJ47NDYZXgaaRyeIUGVyRurrW/mp66QtWFrygy8ChnXyx8C4/sV00z
 CD8Q+fgTwssBROIlpHNG7n3aE78TUElOSRHSj8bq0BDAlHj/cSFD4SHRqwgPoIVn
 /7YAOQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj31m02-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:11 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55e66b88b31so32853781cf.0
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 15:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797117491; x=1797722291;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7UeRCKdory1HQbzOqtu41LKzJWlYdHw2ehrsZvbEkUo=;
 b=enH+4sNQA8iP5ZWKpM/PVT/6dUhSLNMK1hiyyUkATHvaWBS6DTGcCvMaAHtEBKrB0/
 NNmsoU/mSbmfDXHQ0+fPwP6EszeBhw2aZxwEUFpiV27cHELQBTPxqaalD2fxuNGbkIj7
 zxyJ3giVD0MoQWV6ouNcxg9PcgJookUxRrNs47XmKDjKQfsHdt7DJiGRFfi0g+aGVNib
 ZRkve4yr19BrsOnP+b48jPhR1znZXSS/HBgroL3SEKwyd03g1kusv9pm+TzwKbTmQiTr
 NL7kmh1adWn4MJVHFk5K6vceleFS9UuCmDCbGslZMtkbicJMW37iK8FvRFx+xaPSpd6T
 Tcrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797117491; x=1797722291;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7UeRCKdory1HQbzOqtu41LKzJWlYdHw2ehrsZvbEkUo=;
 b=r0+u9uUCk63MwLo/9z8ajTK4RgThDr9yeyWZRqhH38nHq5GhmEv3DrYXidZT1wOKW+
 7QVvLS+zDMFpDkIeyOpFrNcmyB9ZYMuiQPjUJn1HqiWm1Klac0ITgUzAlLCT1ENYf3MH
 7z9Dur6VpWvmfk8NC30TS+3ahjULpEmpUmRJh905TQpdmFCewuyjZcmNkjeRoGuweW4X
 wBplyV4M3LT79hUYJ3NET5jWgVlu2ZwRGpAX7I7hTwpRlWlpt94nxT4CvcgdChJbP8vN
 l46nmUfGzKTgLQ76RSKKYGIbPpRoc1rxDnBr4Yr+ERUgkF+QFrF0i+zKOkWqujat1ND6
 C8hQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFdXWwr9Jvyd/w2KL7Q5qQkuPOLdW1t2/O1fwgxLfbGko4H2XhMP/p8BHoUKCSfZLSuO6pgy+eQmww=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/ZtJR2WJwB4CUYUfWFhLPnPklg7bjhZ6WzD6a9kBRE4AMhar09
 OIdBlEV5CdsDhSmFlZj5iPkfJhHdkxAFHf/WgYZe+OBDATTGfT8x/bmCsMqpOh/r2WvrbIScxQp
 yTz+0JevJLTGcXmUPat5+xrBmEIS12XapsEAYmVrJOUZhbDzMiSM5Dpv2Z0VCBH4vEOXoMP0=
X-Gm-Gg: AZFdTZfq2ckTcjOWOZdUT/eiiJBKKoPbbHMI+LwBj4mCIjSVYJaYySvdqfAWRpEjoKq
 Ho2aqQ54AgZm2bmEkX4cEuRG930vHOfHFGKaConOPSpBpsIKJUI0EtOPGjA21sHPJT9bEF5nsYM
 mfpe7tFuN1jGvYeKQfio6prfi9MAL8+CHbwGo8QzALuRUBecJK7p2rh4XEZ8m6vjL4SGpweMTlh
 aE/6LBkU/q7hRb4RkcOE5RxLR3y0nI7HaUijmEj0IUsMVyds0kTlN0SaLycEqoMhrSqIu/4RSQd
 GRyK0IRhl7lbdSJewYzEJoqPyXMcltU4glq9bHNRY3lPrlXqvmGL6mAbkaTX1jTrlEmXOuinDZR
 brQ1q+jCicpFomUH75zbagiTHQaGXJA0nBlwni3W9uiwnUee/qjA41hnfZf9pVHmMOLtBKqceYV
 du9N5+0EZiZmXpvhVvrUnzgGcl7fS5RlMkvggqUrlmWmV+U8fGQWsVJh5z7PzUpQ==
X-Received: by 2002:ac8:5e08:0:b0:55e:a821:3914 with SMTP id
 d75a77b69052e-55ea9de20b5mr44169041cf.36.1797117490736; 
 Sat, 12 Dec 2026 15:18:10 -0800 (PST)
X-Received: by 2002:ac8:5e08:0:b0:55e:a821:3914 with SMTP id
 d75a77b69052e-55ea9de20b5mr44168641cf.36.1797117490267; 
 Sat, 12 Dec 2026 15:18:10 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 15:18:09 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Michael McAllister <me@michaelmcallister.org>
Cc: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
 jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
 airlied@gmail.com, simona@ffwll.ch, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] drm/msm/dsi: clear the DMA buffer pointer after freeing it
Date: Sun, 13 Dec 2026 01:17:38 +0200
Message-ID: <179711279324.3092400.7708651581086411150.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179458248277.51880.11276326781897812340.msm-dsi-double-free@michaelmcallister.org>
References: <179458248277.51880.11276326781897812340.msm-dsi-double-free@michaelmcallister.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 9o-DsblQ6r2IAqB2U0viwxKqMd1jBK-_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX1UK0xG+WKDJc
 e2PS/LfIsZbpHDxajCUCisYiDj1dGcNSiEmpYRp6oJW7Advx1DGZA8EpDR0F+6xW3UgvxTSKiiJ
 tK5TWxWPGTMqLFmrlW8P2jUg+dZhMbyOWKAFFeWFGhYkt8OKuFQ+UsAjNlie5bjTXNT1lT/AHre
 2VOe/HW7cSKFmSK+DrsAiA0h85kAAfhYTug3yf8k9fCciWaccNQHQpEohxQuUwQPjECp/4OY2aa
 AoKzUVFW8H1UNIQp0P66mlecMm6LCjc8s3bl+8ZQ74sajpmvax06La5QQOlIiXIjF+zTrUNSfB1
 VhRS6GOf0wHk+zMaWgpIB9BajOhAfC9j4IrN5Gso3LANyKpmIxrCbmO8fObe0M67kGFHl/uamJO
 acd91/EG8wtgr9NaZgpriKz8Cd+IAX8LdV/7TflB1qMASfEX5FoYwMQZ1d5NteY/0NGTAQl+sNE
 v2MKQOXTwYEQ1z61DmA==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1dd633 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=e5mUnYsNAAAA:8
 a=pM8hvCte8YNCTZOXfHwA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX11M/d/ZFZrY4
 0Wrsqus74CZDphM6aF22Zr/ULYuqqMRvTHek1KrSJxghZw5nRYjTXN32Z4JKfIYVUKAU6JPWXwG
 YjTPhnq1UU46fDzkhCwZ5tSA6r+wUuk=
X-Proofpoint-ORIG-GUID: 9o-DsblQ6r2IAqB2U0viwxKqMd1jBK-_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120092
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

On Fri, 13 Nov 2026 15:08:02 +0000, Michael McAllister wrote:
> The DSI host survives component unbind. On DSI v2, freeing the command
> buffer leaves tx_buf pointing at freed memory. If a later bind fails
> before allocating a new buffer, another unbind can free it again.
> 
> Clear tx_buf after freeing it, as we already do for tx_gem_obj.
> 
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dsi: clear the DMA buffer pointer after freeing it
      https://gitlab.freedesktop.org/lumag/msm/-/commit/96534b514f32

Best regards,
-- 
With best wishes
Dmitry


