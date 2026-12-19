Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F1E606A698
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 22:41:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wfH6+Yf9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D206A10E140;
	Sat, 19 Dec 2026 22:41:53 +0000 (UTC)
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com
 [209.85.161.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B278E10E828
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 22:41:47 +0000 (UTC)
Received: by mail-oo1-f48.google.com with SMTP id
 006d021491bc7-71ec031ae62so1996593eaf.0
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 14:41:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797720107; x=1798324907; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=91onUNaG4MDUkWTGnZ+Z0MELJ2rxal4qEbQCQZ16nAI=;
 b=wfH6+Yf9fh3g0gZK2AvGvqcfSRR1dtjHJw2ExEOK1AawQDM/+tMdcwuwEmd8YZMNKh
 0u3sXghQCR4ya/ZcbsxxT2efaFMZvIPare5B4rpF6K8SI+4B6IP7z+am/DDX4mg4rZ5v
 Aa/w0lraIqhkdKN7AlsZariFTa7ot/3bOz383ODgVgzLzn7ecgVUiigddRFm+KfxxSie
 v1ekAbpyHb6IhB/ijrx79WhvZaZaPCLBed0eRrrMDilh5S4OfeTZNmZ8Kvgcl1Un18mu
 HR5maOhC7RozS9xkTorUdeV9JqC9Ub9hm/3XizdFwHnQmseXNW1FaaBNYbu9HV63SeXo
 0kxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797720107; x=1798324907;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=91onUNaG4MDUkWTGnZ+Z0MELJ2rxal4qEbQCQZ16nAI=;
 b=yYUkoXEgB4FCebwr0hIDOTSOJZOWsVnLGECLSOgaDg0o57Tx1t3W8ZIAk8F6rJmbYS
 v1yD/MWHQ50vAeVHJ3sEhFmq4djIO1CvMTbdt/Z2iogRL6JSFXnwRIZyLkQyu9AtZnJ2
 tXn+ZWP0gfdl2EjuTg/PZYILJYojN8bza24axTDwX4/awGdig2Rxb71BjE0bsVThI16X
 dsg9h9PKsa6nRblkuoxvqq3yoL8FNyWTBXbMJ6u+jPJIrS+trZHifjm7MTCv7Kwz7nzc
 tmUaUogJmucbkg1H1qKTUXcxtZbRYKO9kEgSiGEuhPNaFQGFjcwYV2Eft9N1SEvQncEy
 /CpA==
X-Forwarded-Encrypted: i=1;
 AL+hErGkeJ8thVi7bcRFKv0VDH6KctZdoGYZiNR5DgNwzl2ESoT9h21iYG48bODWQ1jik7fUtd8yL4klfNg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH5L/0iBO7+g6/C83h40VyRrF/7oQrZXhsInlXVhec2NXVOb0Zj
 bfCFborg7iKFj/bEY+cdHB/Skd7fjVJE1ETdmFyilJt3hWeNziiPIake
X-Gm-Gg: AZFdTZejpez4e0Vc33OSrs3Rhh79MNzCMRYYIxWY0H/0t3X/CAlSTXaWLNDyn/mxNkB
 onu+lcYkxEDJg1/Ivb95wvRQqSOX2fY9FIBF8CdrpNiJHxPcxVQH1P4If6YB/Cs3VL/tGVv6a/c
 Ul18mEVWJwKiy3+8PXVV63aIjd70g8UzzGI3k+3fhJzDRjkxbcNucObuTBbsCNPPrc6x2LQWUZQ
 9buOjXMWfkM8G0Rz43IZ1QrgFEgI/CtOj+JmR2xv/uT/C3SSHcIgqgkOltnfcs9yR5LT1vDKu1c
 bBCnnKu6fWTJvdcAiomjsA14PvOOD8ddRO6rpVLcRqJxyK5993rH4GhKj1Q+TeQMtL1EVP+UBNz
 pldGSinm2ROXfuyq5SyiB0Xa59zKzRjCQSOHgEKclIVUBIBG35VglQFgTHizEE4D/ExINbhMy0x
 jHG3V86l0sCksrFWDNzgreGh2zClsubuHGBWXT/NerM2bpX0HtaHM1XOWfiTYSiX1hKZF+K415f
 CXxBFk5jxxys01r/+CCz7UIZS9istasHSjMmLoAbipAjB9YhA3UOqzeAsBvokb7QJS1Xp+vyfnd
 0ISPmmQiZu6ELny4oh7K/tdcHG9rftGF0ces5nZBlOB5M42EHblJ0NP/2E0T/CWoOY7iWy2DSNg
 UnTIfrrbyc9EqPdVHjCiKATMW8namsIYqgPsA9mJXDbGtAKcaalbVrSW0DqSu8eC1k4evtlPgad
 BQeg9C+KVAepGnN0Yixrv/k8WS7E6nJRGX/fIVS0M1NEKwmHAGy/krimm2ur6Qx58i6CeAZGLLt
 Oqs
X-Received: by 2002:a05:6820:1391:b0:71b:3f6d:6144 with SMTP id
 006d021491bc7-72ec79b0becmr2008416eaf.32.1797720106616; 
 Sat, 19 Dec 2026 14:41:46 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 14:41:45 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v5 00/25] clk: send abort notifications when a parent
 change is vetoed
Date: Sat, 19 Dec 2026 15:41:31 -0700
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43OwW6DMAwG4Fepcp632AEKPe09ph6SYEq2AlWSo
 k4V776kOwz1gCbl8sf2p/8uAnvHQRx2d+F5dsFNYwrly07YXo8nBtemLEhShZIQwtUMLoI9f8F
 Fex4jaDP5CDOCaUiRtrVqWxQJuHju3O2Bfxx/c7r+ZBuzmDeMDgzG69H2+Suhbxke+RbzuHchT
 v77UW7GzPyrR3oI1KgKa6yJOvt+GrQ7v9ppELnHTH8UodykCCSUHXEtKyyaAp8ptabUJqUSZVP
 3usG9trJ9poo1VW5SRaI6w53at6mZ5DW1LMsP4a/5QNYBAAA=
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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

If a provider cannot resume to calculate a proposed rate, fail the
request instead of assuming the clock passes its input through. Hold
runtime-PM references on paths to prepared notifiers before changing
rates, so a failed resume cannot leave them restoring state under a
partially changed clock tree. Keep notifier chains on each clock so
dispatch visits only the handles monitoring that clock.

Given the dependencies on the new clock notifier helpers, I suggest
taking the series through the clk tree with acks from the respective
subsystem maintainers.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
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

 drivers/clk/clk.c                         | 526 ++++++++++++++-----
 drivers/clk/clk_test.c                    | 825 +++++++++++++++++++++++++++---
 drivers/clk/mediatek/clk-mux.c            |  25 +-
 drivers/clk/mediatek/clk-mux.h            |   2 +
 drivers/clk/tegra/clk-device.c            |  36 +-
 drivers/clocksource/arm_global_timer.c    |  88 ++--
 drivers/clocksource/timer-cadence-ttc.c   | 135 +++--
 drivers/gpu/drm/ingenic/ingenic-drm-drv.c |  12 +-
 drivers/hsi/controllers/omap_ssi.h        |   3 +
 drivers/hsi/controllers/omap_ssi_core.c   |  32 +-
 drivers/i2c/busses/i2c-cadence.c          | 245 ++++++---
 drivers/i2c/busses/i2c-rk3x.c             |  26 +-
 drivers/memory/tegra/tegra20-emc.c        |  21 +-
 drivers/memory/tegra/tegra30-emc.c        |  36 +-
 drivers/soc/tegra/pmc.c                   |  14 +-
 drivers/tty/serial/xilinx_uartps.c        |  16 +
 include/linux/clk.h                       |  83 ++-
 include/linux/notifier.h                  |   2 +
 kernel/notifier.c                         |  40 +-
 19 files changed, 1714 insertions(+), 453 deletions(-)
---
base-commit: b8fd42bc9aa0277d658e13ec485df7eabf04772e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/clk/linux.git clk-next
change-id: 20261021-submit-clk-parent-abort-v1-b9232ac83dd1

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

