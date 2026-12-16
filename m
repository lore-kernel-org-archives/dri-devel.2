Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C4E606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:26:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=Ig6erZE9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0221011260E;
	Wed, 16 Dec 2026 09:26:17 +0000 (UTC)
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com
 [74.125.82.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A4A2211260E
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:26:10 +0000 (UTC)
Received: by mail-dy1-f169.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso4118296eec.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 01:26:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tle.id.au; s=google; t=1797413170; x=1798017970; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/Hcy8oZRTgPiRKI3UXSCJmLYQdIjpYYzp8byuJRR8Kw=;
 b=Ig6erZE9igKk+LAVUyr6o0UNY+OyzXjwjOGQrxvWa+dtYinb05LiumruE9lO5UDER/
 7YiwCLGnDgfI0MUow+Jy0px7FqH/IjvXuidR+K/Ne3vnX0vGVaSxsvT/Zy9wStL+VCoh
 FAqVWEXAkJKIynO6iNIurcYKUcDopEv8TExYkjCpc5RxZmDKUhw03Or6MV+GMfbqjs61
 vIXzvQuFjH+BrUtgcUL0aCbjuKzEbHiDAiFc0kC03e/ZWoibGD+WEaXfe8AmW5R3iS7g
 0a+0zHONgXmCDfAb6bJRKSCbsZZ5Im0LTILlDLfsw7cPoFpGoqaEc4aYdaWKTx/BEES0
 rI1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797413170; x=1798017970;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/Hcy8oZRTgPiRKI3UXSCJmLYQdIjpYYzp8byuJRR8Kw=;
 b=GszoKhC0IFa2rPi1yIeq+72GZRLWtMqdecQ9q28QLhIoii8Yo5DGzgfKoYLKrY1TuG
 zspvJptGOvnJ61c2kISgeBpjf3cWh5Cu2IkcGYl8fUDyCLAH/9ed1YGOZlXi812HeKAB
 h50zyzPKX57RmMt389R4lIvs8RFrvqsW6jbIEA03wcd7/a1CU8yT31aKw6+J4FHLINJl
 +ycedp/4UVSkKvngQql55ZuH5Z4Dpz6VticMtpLqy3+3c4+kNWCvloIk0Hd8DBVWlGLQ
 Nx2ZYoLY4eS3rFyjzgMaayhyhRHnCzCzwQRxyq6tAjbpIvhq/M6Ap0wGzZNo0OowpsGD
 41cQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGAdcj8WuqjjRk36/dUagFYdKa8XJXXjZmaaK2pS7g8AvfK+FY/WX5PI7MYLz9hQlvQ7Mg1wUHUwog=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFDropIR9+3oSVxLxa/YuKWSoro6tZg2PGgUhyFuv0ASDclPNe+
 kOvgPqkNoxOSAoXNm1UCutOjOP+XGIptZ8A53dQDZLdKbZ+36TISBsS1PGoj/+EuzFg=
X-Gm-Gg: AZFdTZcoGd124fwJ0ko4fLYovrfJzgu8BdsYD7wNvuITzPHuQn770p5d7SJE1zoWlz3
 nI3035ltZnl7Ih7OwOvsUR4kXfi1e8tkxdqrTaHkAtvaUR9dZ53ip6e92EDj/ZQZNNG5+qWo3zP
 NXscffiKACXA50D03mqKEMEoyZrw1KK9vCA+ZcOTRfb+lmWKecLeUpMNkpJCZsVvDMWBrPNkMk7
 keRLSySLoq9BuiiZ7XiIZqpJVAKzcsg3f8QzA7FOjbBcvAjwdhReKqUstFoVqS3HgajU4+uXABP
 FwxraFbjtn9/ouXJndD9cbAxx9mzKG77iROBnVTL2zF6VdacDqxCIzGOo656QrP6SVzqTnvOx/8
 h7MX3MW1lS7Jm6jZ3zMoEb1VR1z2AD8b0AOk/jFX93JAn/PhEAmyeJdf7b9dZicF9vkyxpAqUOX
 +i+hZ+Xj34xDyN5aqfuQHkqwfv5K9IPj8mi9Gk5ZHv1BLZGaxvAB+NqdCUQ4cTf7S3Xu0Bx5Pnx
 FiCchYDR5GT2MXp6GJN5FhBcvSrM/bnDpFYoe62qlc+sqeTWjwIZGVJd/0BQuW1yV9DQ3vHbBQF
 zIwJzZgFGdO7s34PYUVVR5kNqGjMrbhfxXSYmYGXPZ6hJXDet4hXBoNtC/ouTD0KOkSLpzteI5t
 p9R7j7CxsX18KGos30iXgz4pHnGQ9Ed5pcd8ZtjrVkSx2M1ibm2VIT5nDYjd0bOaUml4fC78wRL
 ubhKeSBB2csr+LvfY=
X-Received: by 2002:a05:693c:2d8a:b0:387:4cfc:7ea0 with SMTP id
 5a478bee46e88-38a57464adbmr2049285eec.2.1797413169764; 
 Wed, 16 Dec 2026 01:26:09 -0800 (PST)
Received: from MacBookPro.lan
 (2403-4800-34cf-9200-90fa-ce94-a96a-7eec.sta.dodo.net.au.
 [2403:4800:34cf:9200:90fa:ce94:a96a:7eec])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a41a9308esm10497759eec.28.2026.12.16.01.26.06
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 01:26:09 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: amd-gfx@lists.freedesktop.org
Cc: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 dri-devel@lists.freedesktop.org, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/amdgpu: don't unload MP1 at shutdown on PowerNV
 before SMU 13
Date: Wed, 16 Dec 2026 20:26:00 +1100
Message-ID: <20261216092600.76067-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261215233933.51378-1-8@tle.id.au>
References: <20261215233933.51378-1-8@tle.id.au>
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A new data point, which qualifies one statement in the commit message:

> Resetting the slot afterwards is not an alternative. With the GPU in the
> failed state, an EEH recovery of its slot completes, but the reset on
> init then fails with the SMU not responding at all.

That holds for a reset done after the failed probe. A reset done before
the next kernel's driver touches the GPU does recover it.

Tested on the same machine and card, stock 7.3.8, bare metal:

 - Normal reboot with amdgpu bound, so PrepareMp1ForUnload is sent.
 - Next boot with rd.driver.blacklist=amdgpu modprobe.blacklist=amdgpu.
   The GPU still has the previous kernel's state (command register 0544,
   BAR 0 at 8GB), so nothing has reset it.
 - Reset the bus below the card's downstream port:
     echo 1 > /sys/bus/pci/devices/0000:02:00.0/reset_subordinate
 - modprobe amdgpu:

  amdgpu 0000:03:00.0: enabling device (0544 -> 0546)
  amdgpu 0000:03:00.0: GPU posting now...
  amdgpu 0000:03:00.0: SMU is initialized successfully!
  [drm] Initialized amdgpu 3.64.0 for 0000:03:00.0 on minor 1

(0544 here is only the PCI core restoring the saved config space after
the reset.) The driver posts the card and does not attempt a MODE1
reset. The same sequence without the bus reset gives the failure in the
commit message: I reproduced that again earlier the same evening.

So the difference from my earlier EEH test is the order: there the driver
had already tried MODE1 and PSP resets on the unloaded SMU before the
slot was reset.

I first noticed this with the card passed through to a KVM guest with
vfio-pci, where a guest reboot works because VFIO resets the bus between
the two kernels.

This suggests a second way to fix it: have the platform reset the GPU
before the next kernel probes it, at shutdown or early in boot on
PowerNV, and leave amdgpu_pci_shutdown() alone. I have only done the
reset by hand, as above.

I can pursue either. Skipping the unload is small and contained in the
driver. A platform reset would not depend on the SMU version, and would
cover kexec too. I would be grateful for a steer on which you prefer
before I send a v3. If it is this patch, v3 will leave the unload in
place for only MP1 13.0.0, 13.0.7, 13.0.10, 14.0.2 and 14.0.3, as the
Sashiko review of v2 asked.
