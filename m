Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35322606A32D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=coA9u+A2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 19A2D112577;
	Wed, 16 Dec 2026 08:37:44 +0000 (UTC)
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com
 [74.125.82.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C87410FABF
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:36:34 +0000 (UTC)
Received: by mail-dy1-f178.google.com with SMTP id
 5a478bee46e88-38699cf08dfso912976eec.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 03:36:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797334594; x=1797939394; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0f58EggS1IbfOt4BPFhnoAWMdoE5PA+CfAv2HMqs/Cc=;
 b=coA9u+A2vO8mKBaXm6dSl6uqGgpn0F5jQMYLpjU4/vJFnKG+5iqtVQ1ODmoMLhDMQB
 31Yh4L/e0gHe83g96CLHj8Ff/zXGlO2WRUsSIKbNYxPzd+UXSqYp8Tx2B/B8DUn+hlTF
 4wFYVpxpiUnrOVw4tuHDN352eON9DH2Ys7ZkvrVqGtBlr43X9/NFHoaBaFSrlXdczHxA
 /+4a8uDOuAEz6dKVgaUkFnJu3nr6GpEhHAjEjdxgCh2ixoBAfGwh6YgyitD2WM1Kf/pq
 P6NjqlxDOOBsf4CIGmK4Z6v4vhn8DLbRf7N2yaJczyxwoi0rUUhQwvqia9kJ1KYZLTTY
 wMxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797334594; x=1797939394;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0f58EggS1IbfOt4BPFhnoAWMdoE5PA+CfAv2HMqs/Cc=;
 b=OW/O0sAEMdP9ln24UthWSJ5+EiQFkhMw1UWw2+oSbREhEZGiFFebeXOtj+iO9VFygl
 s6XZD3vHZYA4SWSsdTkqYD7bgJd5AhFnxyH2WEUGr5eByWhGW4g67drZbhuqB8oDdZJ3
 HZcni6kd1peZEVCgQr7N7jLruwEMrIH5A9EuNRRcVCqFJ3oPMGt06LK8AzS/vOiXGGdA
 TpVkaYfosezD0+eQW2xJhnVaJ7GNTg2FeP1/WJkwZE6kP5gVz35mWz3cTyqarAsIriyo
 jYGLq4eSbIa/MUz0gBAgOscRwIcbdrNk3+hxLMFrLrz6jth/Rw5rciohL8W8StfLj4Z9
 LVow==
X-Forwarded-Encrypted: i=1;
 AL+hErEzuYCcs2fUhCNQRtjtCoiJ4rlicdbJmNovlJWonDlEg6DiAlqX7IP2hkAasRAOEAlE/PsWIrI+iAY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFfHfzxdL9nhTXyRP6FjbHJMXtvI6OUIA9aK8dL0h6GFZkAs53+
 jpyMUMRmmD9aI/54oThJWM+TeIVm6QpvlgMmqTQ0elsagV6hsK299gUJ
X-Gm-Gg: AZFdTZenMbhSOZ1sJrK5Yt3Sl8mUAYiTjJCFAnr4T8s9sHMtHs75KBRIfJ+dT4Tlx8u
 dB7u4WTRafzR+924jotl2v8LnDBwAKIyIWUNFndsxaI8lsGQFv0YGjQV81vn6p57zMwsjjKKPjg
 lHFfW2iGAY8hO8HaKU+mS21Ixj2nHsvZDm0t1NccP8pnOCU9svNJRl7rr2dH/o/ma8dKQnWJbe8
 uMvGAyo4LBxvJNVDUKOLG9Ys3r9Kfw16/tF3hXP6UsUi2To/BQx6eSUswDqtudmIHln/2Fgql4n
 LHzxDL0DRYYEx/0rbfnEcI5iBqaaj560EwXtCQQmn1MMyBChN/zTcR5o4ZS/Y0Ag3vxAmu9edhd
 oUqGARUvb/6n0IUw6HL2R6PGoWSXE1aqk89ZTJA1WwH596wJda1kir7z2B/6VHCDzPhnHpTCrPK
 74giTbQkWdJJyTtfY4FSNEjBQ1vuFQLbb9vG18rbX8t73WBa/MyXHwW4hnSi2P651FjcThkTIYs
 FHJG5YhGmM0H9xkK0VpibmirZrd5POWmQNN7oC8UCzXDBJ49q3FDtJWe3UhhWIGyqOborIy8cwW
 hjUJ7y5nqBIWkeQsBgiP8EvKwXepfeFehXGJFNRSvkZloalQMZ2nJkkgAQMpPy5VNRUMiHpZ61U
 =
X-Received: by 2002:a05:7300:6417:b0:386:3e56:d039 with SMTP id
 5a478bee46e88-389fc90cbecmr11384222eec.9.1797334593455; 
 Tue, 15 Dec 2026 03:36:33 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a4d8e370csm376429eec.24.2026.12.15.03.36.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 03:36:32 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Sidong Yang <sidong.yang@furiosa.ai>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
 Haoming Gao <Naixumogu@whut.edu.cn>, Hu Xinyao <huxinyao@kylinsec.com.cn>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] accel/rocket: Fix BO creation and prep_bo handling
Date: Tue, 15 Dec 2026 11:36:12 +0000
Message-ID: <20261215113615.2018174-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204174009.274509-1-sidong.yang@furiosa.ai>
References: <20261204174009.274509-1-sidong.yang@furiosa.ai>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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

Hi Sidong,

Tested on an RK3588 laptop on v7.4-rc6, where the series applies as is,
stock rocket.ko and this series swapped with rmmod/insmod in one boot,
Mesa 26.3.1 Teflon.

1/3: 4 MiB, 2560 MiB and 4 MiB BOs in one file. Stock:

  failed to map buffer: size=-1610612736 request_size=2684354560
  iova: 0x0000000000400000 already mapped to 0x0000000101fc6000 cannot remap to phys: 0x000000027d489000 prot: 0x3
  failed to map buffer: size=-98 request_size=4194304

The 2560 MiB BO fails with ENOMEM and leaves its IOMMU mapping, so the
next 4 MiB BO fails too. With the series all three are created.

3/3: an LD_PRELOAD wrapper calls PREP_BO with timeout 0 right after each
SUBMIT, on the job's input BOs that it does not also write. MobileNet v1,
21 submits: stock returns 0 for 21 of 609 calls and -EBUSY for the
other 588. With the series all 609 are -EBUSY. SSDLite MobileDet: 21 of
2268 return 0 on stock, none with the series.

2/3: only the path it changes ran (PREP_BO -EBUSY, about 2900 times, no
fault); the skipped sync itself isn't observable.

Results are the same with and without the series (MobileNet top-1,
MobileDet's 12 detections). MobileNet, three processes at once, median
of 50: 13.54/13.66/13.68 ms stock, 13.59/13.52/13.72 ms with the series.

Tested-by: Weihong Guan <weihong.guan@gmail.com>
