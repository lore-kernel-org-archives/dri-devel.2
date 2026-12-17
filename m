Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D53C606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 07:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qoi0BQSx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6F87810E813;
	Thu, 17 Dec 2026 07:18:51 +0000 (UTC)
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com
 [209.85.219.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C661E10E813
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 07:18:44 +0000 (UTC)
Received: by mail-qv1-f46.google.com with SMTP id
 6a1803df08f44-921365696d9so2402786d6.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797491923; x=1798096723; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7bKaP8623olGT9kMHTD+lZjxC+QlHP7d0NVBTPumi3A=;
 b=qoi0BQSxM3O5SUzhVcQ8QvHxwy8v767J+JPQqmdTJMkZMPkyVlyFuuvRxxsLJFwOiz
 kco7ITGdhZfGgYwIfcFx2n7iVprVpuNOhLCn03OHwb2rPaQl25lqbUJ1+xIxhkZijSJ0
 ekOj48s/I8+V+LzgzsaZCFhS2mQ/76nNTaj3V/ic3zkJzGRh28zEmKrGd21Tb8UcMcLS
 AdaZasXfnL387yrWS3C6WJghYEI77CSbjnG90ReVmw1wJlyq/hVw+3vQT+UI8VXIH8+e
 X2OjYb3zdyB/+jCSkifDQEUj3KlOzCKFhaSI97g6nrLEqjW2N0EGR6zD6se9Ll7Hc2jC
 6sag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797491923; x=1798096723;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7bKaP8623olGT9kMHTD+lZjxC+QlHP7d0NVBTPumi3A=;
 b=MC0k26mT2heTUjDYFoCgJ2EVeyWak4O0GduUnFOdkGvxAkSt2m82TqwRXEBgrp91H3
 uVHU4lAfbd3/vCXZczpx8dWKHELxTG6p5pD6jHunhXI5W1xbqXrz4MKYiLCnAq7rtPIv
 CrNZJW0536ZqE7FKf/vYLzWcVRVo5b6xjcFLeBHFk832vqK3p5SnGmA5L3P4a+Fw4R27
 0dwd//ht7hTgpZCg6+phCM3b2QzGo5jHGQNV984qHBDaWjf9gOEcyMtFTU3kmEtKtnh1
 DWrYe3a9WodRKZOdLBX7Etbxpa09dKtpzrxj+7dWcuCpYHIDrsKkxsMms3TxTIE+i/Zl
 CDzA==
X-Forwarded-Encrypted: i=1;
 AL+hErGMte1g5sibIKAYTSQnrWfMTv8Lg6eA+HP17OY1U2R7dRGDp29Q6pSdQE+d8d9M/eSZQeXR30ozTAM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEA9ZNc4VWmB69FpSy/JmRDKZMbfNIng/i+js0CCezxjVcBrpej
 kI2tFoZzNjrIz9kKOHyTYllzDW57gRVsahzWUWM1nZTsSEsxFK6YZIxa
X-Gm-Gg: AZFdTZeajRhznblBg2cgvjI7ddjILTkVCbjIGo0qMBQRVuzfjbhNSyjyMC/rlJl7uel
 qKyvHIP2Rh+baAoVmX5kF7jEOglkl2xYLdvrI9IKzrvH+y5r/cj+OCtpmL92puEMybfLfgwCPIN
 D94DMhz4p5kwzlecNXwEZUo09KF9ur0UwQo5HtokRKTHHaT6aZ0PGPI0+H8YMVwiNJa+NqC4iDf
 L31WC6YvzzJ3USmGdqpZm+pGVamZ/mBSz+DVHk+QBIkbnaEFN8NbWZMpG0D79jZmb7u7VhcXSF2
 BBC9+tfxyFoPBjTMTPDbyfEOxnJq60xkuACTYovZLedkQdjVxTN8UZctJwRwjA9t5wygOs2JBTE
 Q1Y2ycXWWXZR3berITDZwL1MkUmtpZsgZxpu1e1qV0L7i3k/CjjGIAhmqeeped1C7U2OLTb7Rz7
 p9UaNH3G9MJfu49noqlDIHRReAeqvSIZxxix+cZMpbSdRinrXtBP1SFZCI3/Jt3oL3vgxD/Fy25
 0NubHzvkh2PQM9d9JYseG2u9zAFnDjCtSlkLNpkA/ld7CQLdNDc8WhZUapzW2W5fuTZhvmPzQZa
 ylBHzrlke0mcWYvxOyDa4y7rhFSZ/JBV9Hr/iuemWFmjCmJN29R7EYKCFUovEvr9ksnKj5z+cyy
 RAaOxVMc=
X-Received: by 2002:a05:6214:434a:b0:921:1e1e:6b35 with SMTP id
 6a1803df08f44-924532ceeebmr17717216d6.4.1797491923496; 
 Wed, 16 Dec 2026 23:18:43 -0800 (PST)
Received: from [127.0.0.1] ([135.136.37.44]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-924357d38e0sm38094386d6.15.2026.12.16.23.18.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 23:18:43 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 dri-devel@lists.freedesktop.org, linux-usb@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 0/9] drm: handle IRQ_HPD events correctly
Date: Thu, 17 Dec 2026 12:18:32 +0500
Message-ID: <20261217071832.28308-1-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261024-hpd-irq-events-v8-0-6ee949e7a384@oss.qualcomm.com>
References: <20261024-hpd-irq-events-v8-0-6ee949e7a384@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I tested patches 1-7 on a Xiaomi Pad 6 (SM8250) running Linux 7.3.8,
together with Yongxing Mou's "drm/msm/dp: skip sink requests while
the mainlink clocks are off". DisplayPort goes through a USB-C hub.
The port is driven by TCPM and the typec DisplayPort altmode driver,
not pmic_glink.

The test was to pull the charger out of the hub. The hub dropped VBUS
and the tablet took over as source. Shortly after, the hub sent
Attention with IRQ_HPD, and msm_dp read a link status with clock
recovery and channel EQ lost.

Without the series, msm_dp only ran the plug path for a sink it
already had, and the monitor stayed black until a modeset. With
patches 1-7, msm_dp_irq_hpd_handle() retrained the link about two
seconds after VBUS dropped and the picture came back by itself,
3 of 3 times. Hotplugging the hub with the charger in it also worked.

Booting with the monitor attached also showed a picture (1 of 1).

Tested-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com> # 1-7, SM8250, TCPM DP altmode
