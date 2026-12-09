Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32732606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 13:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mcsIl4MO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IWfoqsOw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A0A5C10EACF;
	Wed,  9 Dec 2026 13:27:31 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B446610EBF4
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 13:27:19 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9ASloD1101056
 for <dri-devel@lists.freedesktop.org>; Wed, 9 Dec 2026 13:27:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=3ax9mn/ofTf58q39y3RkDNLG
 6KLQ7HcJYu0WopzqAB0=; b=mcsIl4MOM9h0kKWbXDCsyo640+9WnYSDq37zITJd
 lj5ScIB1SGAu9m6hmck3LMH7DzxdGdgPQHaPqFYR5JlbF03L02ruz0XKDPIH7rRk
 Z/8D/IkNJznkHgpxGGpft/+x9w0G0vEG3qNP0BXYa912UN1TGdorwgfoH1X0w5lQ
 +q/913lbVSJQB88y3UtggpHH9/ZgUOrsOO1WjsjRqeaDBOq9ArYKikAl2oOMlTzR
 JDzbdSLfLQnOzBYturgUuy3HW/iKDolMKaLNXfrG11Cb2Jiy3YUJ7vfmiamBka38
 z3hZvqcpE32MrQVn6whKWSHhDG6L0fUCq8PUhK9o0iMAgA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh93ghx-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 13:27:18 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-3425098ae4bso2191619eec.0
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 05:27:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796822838; x=1797427638;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3ax9mn/ofTf58q39y3RkDNLG6KLQ7HcJYu0WopzqAB0=;
 b=IWfoqsOwC9bYqs3UM2dEmqxycz2BorZQshAQ2lDTUUged/+MyFMSSfa0gQeIvkPgHd
 6qAnz61RvlMlmjgCPWIyNK+gOwOra7xyPxTWAAzDqsIU5+2q76Gb6sOYVkaqO/ZKAVyZ
 /tc/4K0t4dswW2A+T0aknXpwnJ0YcUgViRg+uA+1jqI60827M3wReFaXfJYhteZBc4E6
 aRKC+RyN1qj7JNKWg3FW76O1BeQTJ2xe80wTDtTSVYdm7NCVA955KBjFgYIfZE8CJC1h
 0CRDcJufSZiRVa7H4exnwjdmrbbxw14HD1T50+u3e8re8pp4GpSusPsqj7J4CbXoxEYz
 poBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796822838; x=1797427638;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3ax9mn/ofTf58q39y3RkDNLG6KLQ7HcJYu0WopzqAB0=;
 b=icYxHI0qJDooCsihCAIfXvkP9sebanY8I6QnS89WxlaQ14B0a9bJBhQfgWTZlKkbHf
 XkN7yvGSv0AOr7X77nP7OkCJP+Qq5VF4u+VHXgauxG/e04LyZE/dTuI9e9IYtgtA9tra
 hTxC3RIgJbReyFtav9DSiIiCOb82D3KSKwR7+isAyqfHguqgb4zAE0M2378F/X/AxPKs
 T7HhfOZZLwqKMXtKJ1VgFep0H9dGX02+n7OA17zRKjzi1+MuZ+Ypo58/b9gfZNN9mKZv
 ACufGTUkH+Am7clhN7Utd3G/j8N5f0IOqcDb5g1BbKhwN84nYVcUuSzpQ+FvljafPtPr
 Do5A==
X-Forwarded-Encrypted: i=1;
 AL+hErFMOtVgELQjjX+ST+dvQDNybr/Zw7ZcpoBBwEA0FHoZi44sRO2qQ7F1opwkYtcKjMmBzq16aUCkqNQ=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8AUc1jdGQl4NrpM8rkPqp/eGyD18RL2xQoTSWQPVlxbV1ubNmf
 j33PgbGbUsXjwHtVeUutNPljz2Sh6ZWxWaSXTb7wze0KwaYOsYIv/grLk+vrhGpMyEUOURzhRNO
 g5a5yQfHKqZe//zOgJUNr5Y/uJgzlTMVDbaKGnoA0zBjsAXd5ODGXr+yexwLs928n9a/9wYU=
X-Gm-Gg: AZFdTZdKt/aklLKz2XfeCRPBuk8rXtc9IT9Y17aF9oXGDSsdlZE48pIYCnYa674VTz+
 mtThDoNWP0lU7MijBEhxAbJN4QjGwploz1odOpbKROeiB+rC/zxwGobLp6SDYRlEZ3rAaL/jkWX
 XrUr29XWFguxc7UgQ0NgB7JxvYxsFTNF15p1XW379z2KA0wSE2h45Bn04IK0k/4FDUZIZco3IGZ
 mrfE1h83wXaj4VpMAfgsGzQdS65b1Zl+UwlFu4R84uHeoMO022TdY8Nj1gqGMAtXJKUy/ybx3vW
 JsVLg+b+1t23JXh5MT9CIKGNIac94IKtobcIbspb7vtuGAgEZxM+/wuOHtzEwh4EFs2XjPeN7S7
 KEE35MINU15F/NLmmQ9nolmTcnLGIEKF5ocHbilMqvXIMR/J5gH6U4kRWTwi4xwrz39oQnfjlIS
 ZMlel7tjKzSstM+w==
X-Received: by 2002:a05:701b:450c:20b0:1b3:be0d:696c with SMTP id
 a92af1059eb24-1b5fe712c12mr1947484c88.1.1796822837510; 
 Wed, 09 Dec 2026 05:27:17 -0800 (PST)
X-Received: by 2002:a05:701b:450c:20b0:1b3:be0d:696c with SMTP id
 a92af1059eb24-1b5fe712c12mr1947424c88.1.1796822836914; 
 Wed, 09 Dec 2026 05:27:16 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5fe65774csm9627645c88.3.2026.12.09.05.27.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 05:27:16 -0800 (PST)
Date: Wed, 9 Dec 2026 21:27:04 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>,
 Francesco Dolcini <francesco@dolcini.it>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Pengyu Luo <mitltlatltl@gmail.com>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 linux-usb@vger.kernel.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
 freedreno@lists.freedesktop.org
Subject: Re: [PATCH v8 6/9] drm/msm/dp: don't take extra references on
 multiple plug events
Message-ID: <axlXKDfj34f_SNVp@QCOM-aGQu4IUr3Y>
References: <20261024-hpd-irq-events-v8-0-6ee949e7a384@oss.qualcomm.com>
 <20261024-hpd-irq-events-v8-6-6ee949e7a384@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261024-hpd-irq-events-v8-6-6ee949e7a384@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b195736 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=JkxURQyaf2HWDfi6YhsA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX+Pn2GGkUVkKe
 YY/pDD57l4PHc3LqzpCtwQADkGhrJxpl7a1xr+TMPkTTs83L12z5GuG2j/ZrtY1WRTN9AfsSxx/
 45aKVaylPQ6QqAXReOCnB0jdeJ63IETeRCEwygTGpA82y/lZuN/73HF/APbunGttqq3uQ22EY2r
 h8dFDCSJT3do/asj5HUOkgjobDoXpexZ2R3PTP078WA3vlzoUiJRPVaxMmQrOiYzW8cfgfQpX4d
 bq8BLF17spvUj4UPCuAYUR9vZw0WbGTseQvUOkEJmqQ98EaPZ6wOKScTsNTtoNqjVPcG3CaMfr4
 SHgAVgOqVPSjwMbRz7HaN/G/B9Y/y21W+dUv/GdUIO8UVynylg+guF/4fOvuXHC6rhQBIz78ZPD
 XOg8rKDNxeneauqL/2Wx93YMAq14e9wMPAhhRkioP++GHKUwahAubdFiNce5UdU3NfVQui3xaoZ
 E/L/e02zJaf4Tr5GGkg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX3J5XczMWmkvX
 1TIJpMy/XC8hdaizSnwlTppdr+e9/5VpcJ5m0oG/9uFyy1LhgfsdRHnjyaKsKZUfBO8U2r/d9gZ
 4ilmDUYoFj7zkLZfbo4Kn3GYqtGVews=
X-Proofpoint-ORIG-GUID: iY57sQLIdE25lUFCxBx_SAI-71Eb0Lkk
X-Proofpoint-GUID: iY57sQLIdE25lUFCxBx_SAI-71Eb0Lkk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090050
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

On Sat, Oct 24, 2026 at 03:35:22AM +0300, Dmitry Baryshkov wrote:
> The upper layers might signal multiple sequential HPD plug events. Don't
> take extra references and skip all further HPD plug events until we
> receive the unplug event.
> 
> Fixes: 3ea2d1c3d154 ("drm/msm/dp: turn link_ready into plugged")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

This change landed on linux-next as c354a5ff0cef, and is causing a DP
regression on Nord Ride/RRD.

  [    9.540062] msm_dpu ae01000.display-controller: bound af54000.displayport-controller (ops msm_dp_display_comp_ops [msm])
  [    9.541255] msm_dpu ae01000.display-controller: bound af5c000.displayport-controller (ops msm_dp_display_comp_ops [msm])
  [    9.541290] msm_dpu ae01000.display-controller: [drm] Using Transparent Hugepage
  [    9.541751] [drm:dpu_kms_hw_init:1193] dpu hardware revision:0xc0010001
  [    9.718545] [drm] Initialized msm-kms 1.13.0 for ae01000.display-controller on minor 0
  [    9.720976] msm_dpu ae01000.display-controller: no GPU device was found
  [    9.774131] [drm:msm_dp_bridge_get_modes [msm]] *ERROR* failed to get DP sink modes, rc=0
  [    9.827722] msm_dpu ae01000.display-controller: [drm] Cannot find any crtc or sizes
  [    9.829897] [drm:msm_dp_bridge_get_modes [msm]] *ERROR* failed to get DP sink modes, rc=0
  [    9.879727] msm_dpu ae01000.display-controller: [drm] Cannot find any crtc or sizes

I just sent a fix [1] for that.

Shawn

[1] https://lore.kernel.org/all/20261209131935.604069-1-shengchao.guo@oss.qualcomm.com/
