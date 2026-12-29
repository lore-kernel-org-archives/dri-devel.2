Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 204E660A2617
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 01:01:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hjpHLgn6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7F03E10E0A4;
	Tue, 29 Dec 2026 01:01:42 +0000 (UTC)
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com
 [209.85.210.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4623210E0A4
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 01:01:36 +0000 (UTC)
Received: by mail-ot1-f48.google.com with SMTP id
 46e09a7af769-8665b74fb4fso3536884a34.3
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 17:01:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798506095; x=1799110895; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=cvlj+5HFPGZKJ4IdxV8LRCyBvVpOlqciIHJar3kpB+w=;
 b=hjpHLgn6cPg6QzVNc6qwSQjmeYMVRIvyP6gfBLnRPX83RmDrpChQhIdIRyf/oDIIpk
 U0ZufFkWpQ8HJ/GlubbeBg+8PI7+z2ENowFuNMFXKwQELXGLnYsf+nPEQMdaLsb6WUw2
 aLgS6LzKXzfNFPGWmDo3XeS1C2beLeQgLDoPSKyw56sK5Yr2X6GACu+h8+V9511/WfQD
 Zp53Y3R1DwSi6S8SFHGG0b99kI7Y3qWmiSq38j0M/nIZWLinkFPeYNGueKX6K3UfdDBN
 euM1iiVACtRZO0X/tymzIzvKxyiMfMP/0GLgZe5h80cSjaKiFz+rpcXgrKHatAgJH2wr
 j4Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798506095; x=1799110895;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=cvlj+5HFPGZKJ4IdxV8LRCyBvVpOlqciIHJar3kpB+w=;
 b=yhKT1OoKdCgo8Rcp4qbl8I8miuYERcwv4pDkKgWUBgtG/p4du109jq+1mFlFVV6kup
 Xtdp+gS8crj7WqegY7gZVZw9UDsCAuqMu9wBqWcfHIYF9lq9jIpVg7K08WrkPBTQxvkY
 ZuVO2ZNPvVrxtu9eQ/hi+oZmvc2SpiPPq6KqY7t6R5FIYgWjnkT33jcveviCzfiZfZ07
 0DFTtIFyzwWEfXVjaAovLfr6cPf6d2CFat5xbPlGhV6yEHyYa6+0iozzRJ1BvfRpr/FH
 ImpQ84F49/8iCJV7forvxiZVR5YC9ai+iZ/Kk42ksZ8Xs/xSqLKk+3XCsImhar6uBobc
 oqtg==
X-Forwarded-Encrypted: i=1;
 AL+hErE4wuWiCcEsLZ19l1BUQ4lLNL/4U79gk0E1q1bb7jiRLU84/N0ojy/hTvIkHTHXUcy1y/Pfj5VUw9c=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGi2BF3XETvy5CMvM9VB2V8OHo8hFZ4HLjexeqCG5Fk2DpNlq8Q
 t2A+2Fj+D0XkipayKfvrTws6VoZNdVCcZx6fjCni9kF7BJ0ieMUhL0lT
X-Gm-Gg: AZFdTZczb9kc7ffjOwvmDYtty2paVlfX0I0m8bo7FjCLJ6kKcpGAo0u/MrTfGd1TYK5
 fgyfgq87HkLmgSNXoT3K1lGpuIpK6M9n/gfOdibGLyXURDWIPQnU5//aIUXfc3WVdmr465SO318
 ctQxs+pl/cJc571hMcxn/8CbAerdbdEmgfLSIghRrxJq3AkSZlxEEDQ0VRIBQJ8wwQvNZzKjs8N
 GtFIU3Kmu9x0A/WsGqbg8uA+fm4qDKomVjQ1gu5wzJEOACk3l+d2B/d4GZTIXS1X5F+4YQCFRhw
 jhHHeZoJCADis6qyEud2jK863Knl900xkF04qkb/HBeGfVvdveo6pt2gC4GQGLd+fdPTksRVSQ7
 RQUOAVQTX+Evpg16HP1t+0gejaoegUYn292Xe7vqD0RYgUfjaM80SjXGPSYCfpX2JVBhGG12yrG
 JbHxtwPahn8PeH/Y3up9Q2V+Y7ssOSJfpnAZCT/0XaOcMFdrZSG11vZuHL6ei+loCIGcjQzWM8Q
 9MOnLKTM39Qw5NASucUhFmut2P98uEHp6ksZbsqFKk/gSC6iVFFGbVajychRr5EVT8ggJ8gdSut
 3SFTgvN22/T/Rl9IPIcX2d5nJthoLlPuLpCtfeneETqtRocCEg83cY61jeb+yQoakY3pw/hA8oP
 dk/0o5OKBjbhGZQbAXFv5dFD9byXbdU3xtw2Ith0kThWYNcC1VKMKZ2p9HVm5TX+yHwm4ewTkX5
 XD2UkLBg5eDwgUgApt9sASJfZ+/1io6T0SYfEgt1uyq2C4K3dU34h6QpY5Ulr/CsjZhZI16Gk0W
 ece
X-Received: by 2002:a05:6820:5585:b0:71a:fa12:497d with SMTP id
 006d021491bc7-73ac8df12b9mr12844891eaf.80.1798506095258; 
 Mon, 28 Dec 2026 17:01:35 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 17:01:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v6 00/25] clk: send abort notifications when a parent
 change is vetoed
Date: Mon, 28 Dec 2026 18:01:07 -0700
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43OTW7DIBAF4KtErEvLDPgvq96jygLwOKaN7QiIl
 Sry3QvpopYXViU2j5n59B4skHcU2PHwYJ5mF9w0plC+HJjt9Xgm7tqUGQosQSDwcDODi9xevvh
 Vexoj12bykc/ATYMSta1l2wJLwNVT5+5P/OP0m9P1J9mYxbxhdCBuvB5tn78S+pbhke4xj3sX4
 uS/n+VmyMy/eqQHHBtZQg01Ymffz4N2l1c7DSz3mPGPQhC7FHLBiw6pFiWoRsGWkmtK7lIyUTZ
 1rxuotBXtllJrqtilVKI6Q52s2tRM0JYq1lSzSxWJqkAqKwxIUsWaWpblB7g5j60hAgAA
X-Change-ID: 20261021-submit-clk-parent-abort-v1-b9232ac83dd1
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Prashant Gaikwad <pgaikwad@nvidia.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Ulf Hansson <ulfh@kernel.org>, 
 Dmitry Osipenko <digetx@gmail.com>, linux-tegra@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>, Russell King <linux@armlinux.org.uk>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Andrea Merello <andrea.merello@gmail.com>, 
 linux-arm-kernel@lists.infradead.org, Michal Simek <michal.simek@amd.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org, 
 Sebastian Reichel <sre@kernel.org>, Pavel Machek <pavel@ucw.cz>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Chen-Yu Tsai <wenst@chromium.org>, linux-mediatek@lists.infradead.org, 
 Andi Shyti <andi.shyti@kernel.org>, Wolfram Sang <wsa@kernel.org>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>, 
 linux-i2c@vger.kernel.org, 
 Manikanta Guntupalli <manikanta.guntupalli@amd.com>, 
 Heiko Stuebner <heiko@sntech.de>, Doug Anderson <dianders@chromium.org>, 
 Max Schwarz <max.schwarz@online.de>, linux-rockchip@lists.infradead.org, 
 Paul Cercueil <paul@crapouillou.net>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-mips@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Arnd Bergmann <arnd@arndb.de>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a driver vetoes clk_set_parent(), the mux keeps its old parent,
but drivers that prepared for the switch never get an abort. A timer
can keep a divider chosen for a rate increase that did not happen.
On a veto, clk_set_parent() now notifies those drivers and returns
-EBUSY without asking the provider to switch parents. A provider
failure also sends ABORT so callbacks can restore temporary dividers.
The core then refreshes the rate cache while preserving the rates
consumers requested.

The clock core still stops PRE at the first veto. It sends ABORT only
to the clocks PRE reached, using the same old and proposed rates. On
the vetoing clock, ABORT restarts at the head of the notifier chain,
so a callback can receive ABORT without having received PRE. Only
PRE can be vetoed. A new SRCU helper lets POST and ABORT reach the
rest of the chain even if one callback returns an error.

A notifier can also trigger a nested change with the same rates. A new
helper lets drivers match a completion to the PRE that changed their
hardware. Cadence and Rockchip I2C can then avoid rewriting registers
if they never changed the dividers. OMAP SSI resumes only the ports it
quiesced and keeps the TX divisors for the unchanged rate. Tegra20
EMC restores timings only if it programmed its shadow registers.
Ingenic DRM unlocks its pixel clock mutex only for the change that
acquired it.

For clk_set_rate(), send ABORT when both the input and output rates
stay unchanged. If a divider compensates for a new input rate, send
POST so the divider stays in place. Other consumers can then adjust
their prescalers, I2C dividers and power-domain votes to the actual
rate rather than the proposed one.

If a provider cannot resume to calculate a rate needed by a notifier,
fail the request instead of assuming the clock passes its input through.
Keep idle, unmonitored subtrees from blocking shared clock changes.
Preserve an enclosing rate plan across failed nested requests and detach
children before releasing a removed parent. Hold runtime-PM references
on paths to prepared notifiers before changing rates, so a failed resume
cannot leave them restoring state under a partially changed clock tree.
Keep notifier chains on each clock so dispatch visits only the handles
monitoring that clock.

Given the dependencies on the new clock notifier helpers, I suggest
taking the series through the clk tree with acks from the respective
subsystem maintainers.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v6:
- Handle standalone POST notifications in the ARM global timer and
  Cadence TTC while preserving enclosing preparations across nested POST.
- Reserve Cadence I2C transfers before resume and restore the controller
  only on its first clock enable. Defer divider writes during a master
  transfer when a forced reparent reports POST without PRE.
- Let sleepable Cadence I2C transfers wait for pending clock completion,
  bounded by the adapter timeout. Keep atomic rejection free of clock
  enables and register writes, and wake waiters on every completion path.
- Reject atomic Cadence transfers in slave mode before touching hardware;
  retain the sleepable master's mode switch and slave-role restoration.
- Propagate rate-prediction PM errors only to affected notifier paths,
  allowing shared clock changes through idle, unmonitored subtrees.
- Keep speculative rate and parent/child proposals in request-owned records
  and restore the enclosing request on exit. Grow larger plans in fixed-size
  blocks. Stop child calculation when recursive parent planning fails.
- Orphan children even when their normal detach fails. Release inherited
  enable, prepare and protection votes before terminating the parent, with
  topology and enable changes under the enable lock.
- Link to v5: https://patch.msgid.link/20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com

Changes in v5:
- Send POST when a divider compensates for a changed parent rate and
  check the rate seen by a second consumer in the clock KUnit tests.
- Use the resulting rate on POST for the ARM global timer, Cadence TTC,
  Tegra power domain and Rockchip I2C controller.
- Hold runtime-PM providers on notified rate-change paths before changing
  parent rates; return a resume error and release earlier references.
- Propagate resume errors when calculating proposed rates for both
  rate and parent changes. Cover both failures and retries in KUnit.
- Keep reporting Tegra30 EMC completion errors without stopping POST.
- Preserve the proposed rates in ABORT after a provider parent-switch
  failure, and recalculate cached rates after callbacks restore dividers.
- Preserve requested rates across a failed parent switch so lifting
  a temporary rate limit restores the consumer's request.
- Cover failed provider switches, retry and rate limits in the clock
  notifier KUnit tests. Split the parent-change tests from the rate
  change and runtime-PM tests.
- Release the Mediatek mux notifier guard if selecting bypass fails.
- Reject Cadence I2C input rates that would exceed the requested SCL
  frequency even with both dividers at their maximum.
- Split out the Cadence I2C clock enable leak on unsupported atomic
  transfers.
- Keep Cadence I2C clock references balanced after failed resume and
  validate rate changes while the controller clock is gated.
- Keep the Cadence I2C input rate stable while probe caches the
  initial dividers. Fail probe if the common clock framework cannot
  register the notifier for subsequent rate changes.
- Defer blocking new Cadence I2C transfers until the clock core pairs
  PRE with POST or ABORT for both parent and rate changes.
- Document the SRCU context of completion notifications.
- Link to v4: https://patch.msgid.link/20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com

Changes in v4:
- Serialize Cadence I2C divider updates with clock gating and resume.
  Reject nested changes while a prepared increase is outstanding, even
  if the controller has suspended. Use the resulting rate on POST.
- Pair the Ingenic DRM pixel clock mutex with the change that took it.
- Allocate the first change record alongside the notifier chain under
  the prepare lock.
- Rebase on clk-next.
- Link to v3: https://patch.msgid.link/20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com

Changes in v3:
- Keep clk_set_parent()'s existing stop at the first veto. Record the
  clocks reached by PRE and replay their saved rate pairs on ABORT,
  including across nested parent changes.
- Match driver cleanup to the change that prepared the hardware. Let
  peer callbacks unwind if a Tegra power-domain update fails.
- Keep the Tegra30 EMC usable when either timing check rejects a rate.
  Restore Cadence and Rockchip I2C dividers only after a prepared
  clock increase.
- Pair Tegra20 EMC timing updates with successful preparations.
- Let POST and ABORT reach all subscribers despite callback errors.
- Abort outstanding preparations if clk_set_rate() skips POST. Keep
  notifier chains on the clock they monitor.
- Clarify how a veto affects later notifiers on the same clock and which
  rates are reported on success.
- Use KUnit-managed lifetimes throughout the mux notifier fixture and
  cover child POST suppression, a temporary divider, nested changes,
  multiple handles, completion errors and a retry after an unchanged
  rate.
- Rebase on clk-next.
- Link to v2: https://patch.msgid.link/20261210-submit-clk-parent-abort-v1-v2-0-5f2e80614941@gmail.com

Changes in v2:
- Notify the whole subtree with PRE_RATE_CHANGE before checking for a
  veto, then send ABORT_RATE_CHANGE to the same subtree with the same
  rates, as clk_set_rate() does. v1 sent ABORT_RATE_CHANGE through
  __clk_recalc_rates(), which also reached notifiers that never saw
  PRE_RATE_CHANGE, reported the current rate as both the old and new
  rate, and overwrote req_rate (Brian)
- Move the tests to their own patch, use clk_hw_get_clk_kunit() and
  check the rates in the notifications (Brian)
- Add a test for a notifier on a child of the mux
- Drop Konrad's Acked-by since the fix has changed
- Rebase on clk-next
- Link to v1: https://patch.msgid.link/20261021-submit-clk-parent-abort-v1-v1-1-2936181822fc@gmail.com

---
James Hilliard (25):
      clk: tegra: do not stop clock change completion notifications
      memory: tegra: Leave the Tegra30 EMC state unchanged on clock abort
      clk: let notifiers match completion to their preparation
      soc/tegra: pmc: unlock only for a prepared PCLK change
      clocksource/drivers/arm_global_timer: Restore only a prepared prescaler
      clocksource/drivers/cadence-ttc: Pair prescaler writes with their clock change
      serial: xilinx_uartps: Do not reset FIFOs after an unprepared clock change
      clk: tegra: Restore the power domain only after a prepared increase
      HSI: omap-ssi: Resume only ports quiesced for a clock change
      clk: mediatek: Restore the bypassed mux parent only for its clock change
      i2c: cadence: Reject input clocks beyond the maximum SCL divisor
      i2c: cadence: Check atomic transfer support before enabling the clock
      i2c: cadence: Restore dividers only for a prepared clock increase
      memory: tegra: Restore Tegra20 EMC timings only after preparation
      i2c: rk3x: Restore dividers only for a prepared clock increase
      drm/ingenic: Unlock the pixel clock mutex only after preparation
      notifier: Add an SRCU call for events that cannot be vetoed
      clk: Deliver completion notifications even after a callback error
      clk: send abort notifications when a parent change is vetoed
      clk: Finish pending notifications when a rate change skips POST
      clk: Propagate runtime PM errors when predicting clock rates
      i2c: cadence: Keep master transfers out of pending clock changes
      clk: Keep notifier chains on the clock they monitor
      clk: tests: Check notifier rollback on parent changes
      clk: tests: Check rate change completion and runtime PM errors

 drivers/clk/clk.c                         |  785 ++++++++++++++----
 drivers/clk/clk_test.c                    | 1245 +++++++++++++++++++++++++++--
 drivers/clk/mediatek/clk-mux.c            |   25 +-
 drivers/clk/mediatek/clk-mux.h            |    2 +
 drivers/clk/tegra/clk-device.c            |   36 +-
 drivers/clocksource/arm_global_timer.c    |   93 ++-
 drivers/clocksource/timer-cadence-ttc.c   |  144 ++--
 drivers/gpu/drm/ingenic/ingenic-drm-drv.c |   12 +-
 drivers/hsi/controllers/omap_ssi.h        |    3 +
 drivers/hsi/controllers/omap_ssi_core.c   |   32 +-
 drivers/i2c/busses/i2c-cadence.c          |  299 +++++--
 drivers/i2c/busses/i2c-rk3x.c             |   26 +-
 drivers/memory/tegra/tegra20-emc.c        |   21 +-
 drivers/memory/tegra/tegra30-emc.c        |   36 +-
 drivers/soc/tegra/pmc.c                   |   14 +-
 drivers/tty/serial/xilinx_uartps.c        |   16 +
 include/linux/clk.h                       |   83 +-
 include/linux/notifier.h                  |    2 +
 kernel/notifier.c                         |   40 +-
 19 files changed, 2406 insertions(+), 508 deletions(-)
---
base-commit: b8fd42bc9aa0277d658e13ec485df7eabf04772e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/clk/linux.git clk-next
change-id: 20261021-submit-clk-parent-abort-v1-b9232ac83dd1

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

