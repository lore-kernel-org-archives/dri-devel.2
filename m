Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC59E606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OrpOhuTK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3EC1610EAA8;
	Sat,  2 Jan 2027 10:50:08 +0000 (UTC)
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com
 [74.125.82.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 433E610E4C8
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 15:26:35 +0000 (UTC)
Received: by mail-dy1-f177.google.com with SMTP id
 5a478bee46e88-387486ad5abso16831172eec.0
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 07:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798817194; x=1799421994; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=7YlG7PHb1zMCaR5pXaFkVr2vu/M3FqWbMIgiNej4cpc=;
 b=OrpOhuTKP6bNulnidrfzH4xaYVijVtmR4JPtq5wKBGkxaNXDCqfSg+KAvhINsLDmqV
 RktSUvVb1RLZUGAFmTlmLGfcYRsppSBU6NWPBIFQ8ZdiYyrybm9GP3e0dbfLyQVeCvpp
 ORrbd5VSuRRu32RSQ04PwkUcucY4VC9vrMjevoQqdzGO9X5WjFbiwPgNXscyAdolfa4E
 xYjHmlvmcgIfxoLGPl0jnHTx3zWkbEAgokFB9UpDibfgYtFUG46n8LZX+5NRVGqqGM4i
 XBK8vv9YgGj+JUmHI02JIAOC/+rLSbOC5uY+KLXAutzyfGJcRFgLLIIjEHFuaZo99+ob
 2bWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798817194; x=1799421994;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7YlG7PHb1zMCaR5pXaFkVr2vu/M3FqWbMIgiNej4cpc=;
 b=C4yyNC5v95TMfgqsa01/1oPUz0AUs+sdQSwoxAQcefwZiTMAcAMyrTdaZ530Sq2pjT
 84ES3B4AePXBGTFWEO2Qf3XeP9ZHwad9fjD8wiQvCiRCF1luiL9jUNzqI2z++DT2vJxE
 X3BnNq6WaBgJeMz9HXxZgIJ4BaCoPA/AcI+EA89O3W3llNq6cf9N6YWReVnLvPITs439
 BkuNBzLsqAFlEc98dBtN2rDlZHt5s5OtW0u6ibg34WRcJjxFQNsMQB7G9C0KQ2Mhv8OL
 OfGa6V4qBMEjUkDn3lAirawovHYlrK2ZujX9q4y2bnqKOgOnOaBllzXDPFgUhP1qR9kT
 WQUQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFLi2vXdTYGhAW5iszbUkCZV9x7XI6ApgfrRzPJv8yIZ9d494DhYmtkfcbjO5Bhdt3Z+dZEjfxydwM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGeEeePTJlKY0DAOcCFexEZ6YFyj3fsrV84uC2t65vdX6pFh5r1
 TpMZOaGD3w3eLeSma+WAcD/1ih8lOb6l9zNEzJSxNPwqKe86RyTK4fRs
X-Gm-Gg: AZFdTZc/15+KuehA+rZDLCQsGxHbakumCP7ftORblLmgIlGoCYmPm+kijwwO1W96lUd
 sXFN+eeyDtqEPU41Cky4xs7fZAcre+n3M8MUsyM25J2oYcOTmbk+rYGglRso+omxCtskEhA/BpO
 vwZHTDhVJN7r3e6Tfsdh9AtS6Z0v29VJSg1cRIcrsyVU1A9DVusqXyJbsqILM240keP5zSRF7Pd
 54I/G1zSkXkCm81cKWutzhcHEFhSX+7G5cM5tsk2DxQuFPxsj2HLZ7gfQUfHnvnr39+a/L0nP6z
 0VxehUAs3Kc3PyaviIh1kiFCvd9pI0ITupz96gPSMQ9pgDESRd+bvuJbxHI71qc+nTI3quW1CnK
 t5zckFAs3xCP9A/6HvfKXWNgDoEEZ6Z9XklDbmaxJIfaqWBh8Y9M4NuC2lr6aAmeKCbb6khuLQL
 AzB7JyLXAqEgShRYSKN6chEnLkJPKjHnsvYOvKoSy0m1a7thSaw2aq/bPF1dLyLH4MvQq8NyH9O
 liaxEsoY2S8ZABDQOckVxcvWAlrHiKm+Y9J9djnL237cll3u60UdppwfSLRxSyzE4jwM3Ws6zSx
 +eTc/wwjM5KyyoQ5ekjxE/A1GYuJgJOE9b5OjDolNE438ZLCC0w26lXUS/p5fRdmdueXoVwtJSa
 eQ59edN3iBF6fO6+F
X-Received: by 2002:a05:7300:80d6:b0:387:43db:4d6 with SMTP id
 5a478bee46e88-38b18345ef5mr52833949eec.5.1798817194337; 
 Fri, 01 Jan 2027 07:26:34 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net
 ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38ab4b131c0sm127173639eec.4.2027.01.01.07.26.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 07:26:34 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
 Robert Foss <rfoss@kernel.org>, Arun Iyengar <aiyengar1990@gmail.com>,
 Sidong Yang <sidong.yang@furiosa.ai>, Gyeyoung Baek <gye976@gmail.com>,
 Igor Paunovic <royalnet026@gmail.com>, Jiaxing Hu <gahing@gahingwoo.com>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] accel/rocket: Fix the removal of the NPU cores
Date: Fri,  1 Jan 2027 20:56:24 +0530
Message-ID: <20270101152618.1e69f08d28578c16@lapis-mainline>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:58 +0000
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two fixes for probe and removal of the rocket cores, both for stable.

1/2 locks the two against each other. 2/2 releases the resets, clocks and
interrupt of a core while rdev->cores, which they point into, is still
there.

Changes in v2:
- Two patches.
- New 1/2: two cores unbinding at once could tear the device down twice
  (Sashiko).
- 2/2 has no devres action any more, which would have deadlocked on
  rocket_cores_lock (Sidong). Each core has a devres group instead.

v1: https://lore.kernel.org/all/20261230104711.12a127184be9-utsavbalar1231@gmail.com/

The lock in 1/2 follows Arun Iyengar's v4 4/7. On top of that patch only
2/2 is needed (git am -3). With Sidong's "Count a core only after it is
initialized" or Midgy Balon's v13, one hunk in the error path of
rocket_probe() conflicts: keep their lines and the devres_release_group()
call.

Tested on an RK3576 (PamirAI Lapis One) with KASAN and lockdep: v7.4 plus
Jiaxing Hu's v19 1, 4 and 5, with the resets and clocks still taken the
way mainline takes them. Failed and deferred probes were forced with a
test-only parameter. I have no RK3588.

On the board without the patches, 100 runs each of module unload, rebind,
a failed probe and a deferred probe give 1400 to 2800 use-after-free
reports per test, from clk_bulk_put() and
devm_reset_control_bulk_release().

On the board with both patches, 100 runs each of: module load and unload,
unbind and bind in both orders, a failed probe, a deferred probe, both
cores unbound at once, unbind against rmmod, bind during unbind. Five
runs each with delays added inside removal, release and teardown. No
report, and the NPU still computes the right results after it.

In an emulator of the board, with a delay added, unbinding both cores at
once oopses in drm_dev_unregister(); with 1/2 it does not.

With Jiaxing's 3/7 the resets and clocks no longer point into rdev->cores
and only the interrupt handler does. In the emulator a DEBUG_SHIRQ kernel
then reports rocket_job_irq_handler() reading the freed array, and with
2/2 it does not.

Left to Arun's series: a file that stays open while the cores go (7/7),
and a rebind that takes the slot of a bound core (4/7).

Utsav Balar (2):
  accel/rocket: Serialise probe and removal of the cores
  accel/rocket: Release the devres of a core before its slot goes away

 drivers/accel/rocket/rocket_drv.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.98.0

