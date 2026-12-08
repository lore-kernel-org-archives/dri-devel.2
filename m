Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B671606A336
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xi6oTLfr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 678AC10E570;
	Tue,  8 Dec 2026 16:33:07 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7B8D210E7A2
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 16:33:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A10D9622BC;
 Tue,  8 Dec 2026 16:32:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 840B81F0092B;
 Tue,  8 Dec 2026 16:32:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796747579;
 bh=4iDv/tbiWRFFmiT57wPeRqQvzP0c13JMubfgLSeyEt0=;
 h=From:To:Cc:Subject:Date;
 b=Xi6oTLfrAW1k55EOLp/4EzJV+oPTy3causbWIQpSlIIBt4OadjmiZM/jyyEQtRFVP
 3PzWZEuS0Awr9WYlwf/zxa8oW4ScNsl6cEXgRxu6yztsV0Df8mYvn1G8NobVjgocYn
 XjNGxvyc57N/EGFTAIq/IyC7Ag/dpqW/IW72QJwxSosxZBZBj4uVHKHnhFE6zL5hbV
 xfbkhW2lijnH/WODT7Rg2Z4hmWDSbQcVxSgRwJy5Ie5xCB31cft/KRuCqJiEFOOgk1
 HdUgCsolwqSTE67iQIe/4adpmM6VUJ/6A4NTJFEi74rUlWNFPezmLW94YYNUpiO1ot
 WnLniwavyMprg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org, Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, linux-media@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org
Cc: linux-kernel@vger.kernel.org,
 =?UTF-8?q?Cl=C3=A9ment=20Le=20Goffic?= <clement.legoffic@foss.st.com>,
 =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>,
 Akash Asthana <akashast@codeaurora.org>,
 Alain Volmat <alain.volmat@foss.st.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Andi Shyti <andi.shyti@kernel.org>,
 Antti Laakso <antti.laakso@linux.intel.com>,
 Asmaa Mnebhi <asmaa@nvidia.com>,
 Bakulchandra Shah <Nehal-bakulchandra.shah@amd.com>,
 Carlos Munoz <carlos@kenati.com>, Carlos Song <carlos.song@nxp.com>,
 Cedric Madianga <cedric.madianga@gmail.com>,
 Dong Aisheng <aisheng.dong@nxp.com>, Elie Morisse <syniurge@gmail.com>,
 Enrico Zanda <e.zanda1@gmail.com>, Fabio Estevam <festevam@gmail.com>,
 Frank Li <Frank.Li@nxp.com>, Gao Pan <pandy.gao@nxp.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Hans de Goede <hansg@kernel.org>, imx@lists.linux.dev,
 Israel Cepeda <israel.a.cepeda.lopez@intel.com>,
 Johan Hovold <johan@kernel.org>, Khalil Blaiech <kblaiech@nvidia.com>,
 linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
 linux-i2c@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
 Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>,
 Piyush Malgujar <pmalgujar@marvell.com>, Robert Richter <rric@kernel.org>,
 Roja Rani Yarubandi <rojay@codeaurora.org>,
 Sakari Ailus <sakari.ailus@linux.intel.com>,
 Sascha Hauer <s.hauer@pengutronix.de>,
 Shyam Sundar S K <shyam-sundar.s-k@amd.com>,
 Siemens Networks <michael.lawnick.ext@nsn.com>,
 Suneel Garapati <sgarapati@marvell.com>,
 Vadim Pasternak <vadimp@mellanox.com>,
 Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>
Subject: [PATCH v2 0/9] i2c: Fix 9 critical and high bugs across I2C bus
 drivers
Date: Tue,  8 Dec 2026 16:31:43 +0000
Message-ID: <20261208163248.1658285-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These issues were reported by Sashiko.

v1 => v2:
 - Rebase onto next-20261207
 - Drop i2c: omap patch to avoid conflicting with Alexander Sverdlin's earlier submission
 - Rework i2c: sh_mobile to avoid dmaengine_terminate_sync() overhead on normal completions while synchronising timeout/NACK paths
 - Rework i2c: stm32f7 DMA abort to use complete_all() and bounded wait_for_completion_timeout() to close the dual-IRQ thread race
 - Collect Reviewed-by, Acked-by, and Tested-by tags

Cc: "Christian König" <christian.koenig@amd.com>
Cc: "Clément Le Goffic" <clement.legoffic@foss.st.com>
Cc: "Niklas Söderlund" <niklas.soderlund+renesas@ragnatech.se>
Cc: Akash Asthana <akashast@codeaurora.org>
Cc: Alain Volmat <alain.volmat@foss.st.com>
Cc: Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Antti Laakso <antti.laakso@linux.intel.com>
Cc: Asmaa Mnebhi <asmaa@nvidia.com>
Cc: Bakulchandra Shah <Nehal-bakulchandra.shah@amd.com>
Cc: Carlos Munoz <carlos@kenati.com>
Cc: Carlos Song <carlos.song@nxp.com>
Cc: Cedric Madianga <cedric.madianga@gmail.com>
Cc: Dong Aisheng <aisheng.dong@nxp.com>
Cc: dri-devel@lists.freedesktop.org
Cc: Elie Morisse <syniurge@gmail.com>
Cc: Enrico Zanda <e.zanda1@gmail.com>
Cc: Fabio Estevam <festevam@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>
Cc: Gao Pan <pandy.gao@nxp.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Hans de Goede <hansg@kernel.org>
Cc: imx@lists.linux.dev
Cc: Israel Cepeda <israel.a.cepeda.lopez@intel.com>
Cc: Johan Hovold <johan@kernel.org>
Cc: Khalil Blaiech <kblaiech@nvidia.com>
Cc: linaro-mm-sig@lists.linaro.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-i2c@vger.kernel.org
Cc: linux-media@vger.kernel.org
Cc: linux-renesas-soc@vger.kernel.org
Cc: linux-stm32@st-md-mailman.stormreply.com
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>
Cc: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Cc: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>
Cc: Philipp Stanner <phasta@kernel.org>
Cc: Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>
Cc: Piyush Malgujar <pmalgujar@marvell.com>
Cc: Robert Richter <rric@kernel.org>
Cc: Roja Rani Yarubandi <rojay@codeaurora.org>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Sascha Hauer <s.hauer@pengutronix.de>
Cc: Shyam Sundar S K <shyam-sundar.s-k@amd.com>
Cc: Siemens Networks <michael.lawnick.ext@nsn.com>
Cc: Sumit Semwal <sumit.semwal@linaro.org>
Cc: Suneel Garapati <sgarapati@marvell.com>
Cc: Vadim Pasternak <vadimp@mellanox.com>
Cc: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>

Lee Jones (9):
  i2c: imx-lpi2c: Clear rx_cmd_buf pointer after freeing in
    lpi2c_imx_dma_xfer()
  i2c: qcom-geni: Clear dma_buf pointer after releasing DMA buffer
  i2c: sh_mobile: Terminate DMA before freeing bounce buffer in
    sh_mobile_xfer()
  i2c: stm32f7: Prevent duplicate execution of
    stm32f7_i2c_dma_callback()
  i2c: stm32f7: Allocate smbus_buf separately for DMA safety
  i2c: usbio: Validate full reply length in split-read loop
  i2c: amd-mp2: Synchronise IRQ completion with command timeout
  i2c: mlxbf: Reject zero-length SMBus reads to prevent stack overflow
  i2c: octeon: Guard to_pci_dev() with dev_is_pci() in
    octeon_i2c_set_clock()

 drivers/i2c/busses/i2c-amd-mp2-pci.c  | 29 +++++++++++++----
 drivers/i2c/busses/i2c-amd-mp2-plat.c |  5 ---
 drivers/i2c/busses/i2c-amd-mp2.h      |  3 ++
 drivers/i2c/busses/i2c-imx-lpi2c.c    |  4 ++-
 drivers/i2c/busses/i2c-mlxbf.c        |  8 +++++
 drivers/i2c/busses/i2c-octeon-core.c  |  3 +-
 drivers/i2c/busses/i2c-qcom-geni.c    |  2 ++
 drivers/i2c/busses/i2c-sh_mobile.c    | 15 ++++++---
 drivers/i2c/busses/i2c-stm32f7.c      | 46 +++++++++++++++++++++------
 drivers/i2c/busses/i2c-usbio.c        |  4 +--
 10 files changed, 90 insertions(+), 29 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

