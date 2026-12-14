Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F39606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:24:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nBw4Qdwy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C69D10F89F;
	Mon, 14 Dec 2026 17:24:09 +0000 (UTC)
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com
 [74.125.82.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6652E10E4F8
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 12:32:44 +0000 (UTC)
Received: by mail-dy1-f177.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso8551818eec.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 04:32:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797251564; x=1797856364; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=V7I6w30zjsKSupxoqI90eQ4XPRjyZozndAWsrQ4lnek=;
 b=nBw4Qdwy58vAZUb75NHUDUcUqFK1MDRTYyQI6cK1+wfKsfGu9guAMGvVhVgtjINN37
 WaCGRzKUYzAQQ7u2QKyLHdFeuLoTeYaWVuwlDwztkFPBWqQYpJRK/ApCogjYoM1xWRed
 4KVGwHu1EGSRN6X8lp2EWMzdJ4QOTuyZMWGd5Ifc7EinP243nzBHGNWaiGn5i+RWsCQg
 +hL3gghbgaiK04iK/FM4HRgVfB0xUqIaKU35FfduxaE01xTt/UsCvlQNu+1G1KCa70Zs
 pS1SceYAIBhRs23qtqcozA0mfq6euhn6Moee6mV8hLfWOAq8BFMSyPC0YTVt3IoCTKcm
 UMKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797251564; x=1797856364;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=V7I6w30zjsKSupxoqI90eQ4XPRjyZozndAWsrQ4lnek=;
 b=CHnkAkX574h0Z2D3psfzdHFxgqV5m9qIkpl18/NgrN+1zH9mAE4ULPPhIZj5srndcV
 R0OMCEl+HfA7xaLcmgpnBqdb+y7d1n02lKLNdW1QGseTnVQ7itvbEhDAzYEWlP1BL/pb
 Um0aG6pMyoopvM/rANZjhO6i3splKAO+3HuYoXMLbabaVDpYlY9m+RqmaZgOyDb0wSt+
 IlHaxYOtp+/RvM+iZQaPKj5UEwkABVpWcFc9qQ4DfsOjMgB4egLuBsixImGud923lXU4
 3YUlLxSmNLU8pi9EBmRu2WwQQ/Dsp3HN9yfQnvU/f7tWKiQ3HtZryF87GSVt0ZiHWMtE
 Swhg==
X-Forwarded-Encrypted: i=1;
 AL+hErEcdC9r9JRnwES4uqgL6tyA01vsn6RLFWEp81JK6X9WIv9SzUuUN2fLf46eA09DqgJLPvbxXyQfkbE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEO2py8WwUePTzCGfup4pbqXIsn9/MlGU0F42LSiX8vOKd5qWS2
 i46/VQm/ZNU0ad/qP7XuhKdlTSVbta77lwIwByFdPi8JCJGicgi4Ie77
X-Gm-Gg: AZFdTZeWFbgl37Q0/OJ838GWN7eaXIhBzXUP+Td+ma9nysiEGO+w6o2KvRpwDpIqbJH
 Ss34/So17p4EDmCpIf+QjethztV7ajxBeP/ZmGRMhrvCvncMrfVyVoIj08BodYsmc+2eRG9Jmxu
 d2ycO1+5Mx2c4YikkWBQAk8Dsp/TM4S1RQT3nYFMqYYXbg/2DvcDTZ6JUxsvOAvwjqKCZEhJ2jN
 ki/1jFLRSuA6ZtqWcE8ofInWb/MM+k9Qwi+nCpWl7JNCdBRJXQ3T3GasQ9uSN65yTf1KUsXlB8A
 ZGAVuO12g/Fwo5VDrwtPvw0kf04jsxGpkbIdfzBTHcXrUx2ZGQWvIg42uSn9PwQESK1FFCPHEsP
 t2Yu8/TTDwEAruszKkKLkYV7iufZcn57Uwq6Brf+ubE94i8Xo0jaQO8uSjFGKceIFx8o1vsbre+
 FGsdqKL6WwVHyYlMW5AqPSMXB9Znws30WmOJEHhwuVQf+ZGmJB2CcUANDsixwpv4x2tcZAUHMKh
 3hafxyBisiJFYfVfie3sDURyNs7HZzrIpSGDUq2fnzHU3t3/uNlprAdfI+nQ6hutxmr00ZCM+4K
 S0C6EgSua4J5PzH6XuAr5c/tmmFEA2Hf21LKjo1KUtaOB0ZAwPPjohAZe1yEGF6cf9VToP4g6gA
 =
X-Received: by 2002:a05:7300:8cac:b0:386:b3e6:e741 with SMTP id
 5a478bee46e88-389fc95355emr7129485eec.26.1797251563295; 
 Mon, 14 Dec 2026 04:32:43 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f76daffdsm31531636eec.19.2026.12.14.04.32.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 04:32:42 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Igor Paunovic <royalnet026@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
 Robert Foss <rfoss@kernel.org>, Sidong Yang <sidong.yang@furiosa.ai>,
 Diederik de Haas <diederik@cknow-tech.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Nicolas Dufresne <nicolas@ndufresne.ca>,
 Jonas Karlman <jonas@kwiboo.se>, Guangshuo Li <lgs201920130244@gmail.com>,
 =?utf-8?q?H=C3=BCseyin_BIYIK?= <boogiepop@gmx.com>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 00/11] accel/rocket: DVFS for the RK3588 NPU
Date: Mon, 14 Dec 2026 12:32:26 +0000
Message-ID: <20261214123230.1896182-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260922080114.44662-1-royalnet026@gmail.com>
References: <20260922080114.44662-1-royalnet026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Igor,

I ran the series on an RK3588 laptop (YourLand CodeBook, all three NPU
cores enabled, vdd_npu_s0 on an RK806) with mainline TF-A v2.16.0 as
BL31. Tested-by tags go in replies to 7, 8 and 9, the patches whose
behaviour the runs below cover; details here, with data for your Q2
and Q3.

Base: v7.4-rc6 (292ac9b693fa), where 1, 2, 3 and 5 are already in, in
some form. 4 and 9 needed hunks moved by hand, as rocket moved under
them since drm-misc-next 8ef59ee79407:

- 4: rocket_open() now calls rocket_vm_create() (was the IOMMU domain);
  the probe error path keeps devres_release_group(); rocket_job_open()
  already keeps its list in rocket_priv->scheds and frees it on close,
  so the n < 2 kfree() was dropped. Not exercised beyond rmmod and
  insmod, so no tag on it.
- 9: rocket_devfreq_record_idle() in rocket_job_handle_irq() went under
  job_lock, after the stop that now sits there, and in rocket_reset()
  before iommu_detach_group().

The rest applied as posted, rocket built as a module. On top, for this
board only, I deleted the 900 MHz and 1 GHz OPPs: a laptop's cooling,
and 750 mV is what the rail ran at before the series.

User space: Mesa 26.3.1 Teflon, LiteRT 2.4.1, MobileNetV1 quant 224
(Grace Hopper) and SSDLite MobileDet (COCO, QAT), one process; times
are the median per inference. The CRU selector (CLKSEL_CON74 bit 0)
read through /dev/mem in the middle of each run, as in your cover.

Pinned OPPs (userspace governor):

  OPP       CLKSEL_CON74  vdd_npu_s0  MobileNetV1  MobileDet
  200 MHz   GPLL          700 mV      13.46 ms     39.06 ms
  400 MHz   PVTPLL        700 mV       8.47 ms     24.99 ms
  600 MHz   PVTPLL        700 mV       7.20 ms     21.68 ms
  800 MHz   PVTPLL        750 mV       6.79 ms     20.37 ms

The same top class (military uniform, 230/255) and the same 12
detections above 0.5 at every OPP.

simple_ondemand:

- Three processes, 5 bursts of 3 x 800 inferences: 600-800 MHz on the
  PVTPLL within 3 s, all three cores active, about 7.5 ms per
  inference each (some 395 a second together); idle, back to 200 MHz
  on GPLL at 700 mV with all three cores runtime-suspended; then up
  again. Five full cycles, same output, no SError, no reset.
- One process, 10 bursts of 1000 MobileNet inferences: it stayed at
  200 MHz throughout, while your cover had one client at 232 a second
  under the governor. On Q2, maybe the reason: here one process's
  jobs alternate between two cores (12943 and 12900 interrupts on
  cores 0 and 1 over 600 inferences, none on core 2), so with the
  maximum over the cores each one shows about half of what the NPU
  does. That's inferred: this build has no dynamic debug, so I
  couldn't read the busy ratio devfreq saw.
- rmmod with the clock pinned at 800 MHz and the cores active: clean,
  CON74 back on GPLL, scmi_clk_npu 200 MHz, 700 mV. insmod again binds
  all three cores and runs at 200 MHz.

Nothing from the kernel in any of it, and the board's serial console
logged no reset. The cooling device registers (devfreq-fdab0000.npu);
the NPU zone read 31.5 C after the pinned runs (trips not checked).

Two observations from before the series, with Rockchip's NPU driver
(an out-of-tree port) on the same board and firmware:

- On Q3: with no driver bound, scmi_clk_npu reads 750 MHz at boot on
  this firmware, not GPLL's 198 MHz, so here the firmware leaves the
  NPU on the PVTPLL. That driver, asked for 800 MHz from the DT (read
  back 750 MHz), reset the board at insmod, with nothing in the
  journal (no console captured that day). Rocket powers the islands
  after assigned-clock-rates has set 200 MHz, so on this firmware the
  property looks needed. I haven't booted Rocket without it.
- Powering the islands down on the PVTPLL also reset the SoC. The
  driver set 400 MHz with the NPU powered and the NPU ran; after the
  probe, when the driver powered it off, the console showed nothing
  more from Linux, only the next boot's DDR training. Once that driver
  put the clock back to 200 MHz before each power-off, 400 to 800 MHz
  ran with no reset. 8's message and comments give the power-up
  failure as the reason; here the power-down needs it as much, and it
  is 9 holding every core while raised that keeps the other cores'
  islands from going down on the PVTPLL before the last one restores
  the rate. Maybe worth naming in 8 or 9. Not tested: whether one
  island alone going down triggers it (that driver powered off all
  three).

Not tested: 900 MHz and 1 GHz, thermal throttling, system suspend, the
shutdown hook and kexec, unbinding single cores, RK3576.

Thanks,
Weihong
