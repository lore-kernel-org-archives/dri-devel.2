Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A36E606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 23:21:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oygBm6Ja
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DFD0010E765;
	Wed,  9 Dec 2026 23:21:02 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D0EF010E765
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 23:20:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 75FE9436FC;
 Wed,  9 Dec 2026 23:20:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 262431F0092B;
 Wed,  9 Dec 2026 23:20:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796858456;
 bh=Yuxz7jv/Jb7K+RqAZpI03TApoxdU61nsvuLajJnoP5U=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=oygBm6JaviqTcwLGfkXGOItARpV086/VvbRF1jeQvRrWxjItzy32ou4Rj/Q4YydVf
 ZWAxZ+FzV5cEe3cWhnVfFf5VczGKA+6K4+KQ8ZF5KZioP7ErU1Q9T0MaMkOzo7inIX
 Pjgw16eLfM6+5Se966RdMiIlezCWd+m9uCtn8AHR73hUCSyTSc971CJZFk6vA9tOPn
 UrGVh6nqbJlGf6p1WynQtEPzxPyXuoadnWsV3fJW5peWJcpYWQzLir+oZrgLtkykwq
 6Dj760ps0afLmUiB85V4y9T5E2zU/zNBPRUZPelyehpvdFMu4e+4Nz6m2Si1H99CJw
 fYdWOKIThkAsg==
Date: Thu, 10 Dec 2026 00:20:52 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Sumit Semwal <sumit.semwal@linaro.org>, 
 Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, linux-media@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org,
 linux-kernel@vger.kernel.org, 
 =?utf-8?Q?Cl=C3=A9ment?= Le Goffic <clement.legoffic@foss.st.com>, 
 Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>,
 Akash Asthana <akashast@codeaurora.org>, 
 Alain Volmat <alain.volmat@foss.st.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Antti Laakso <antti.laakso@linux.intel.com>, Asmaa Mnebhi <asmaa@nvidia.com>, 
 Bakulchandra Shah <Nehal-bakulchandra.shah@amd.com>,
 Carlos Munoz <carlos@kenati.com>, 
 Carlos Song <carlos.song@nxp.com>, Cedric Madianga <cedric.madianga@gmail.com>,
 Dong Aisheng <aisheng.dong@nxp.com>, Elie Morisse <syniurge@gmail.com>, 
 Enrico Zanda <e.zanda1@gmail.com>, Fabio Estevam <festevam@gmail.com>,
 Frank Li <Frank.Li@nxp.com>, 
 Gao Pan <pandy.gao@nxp.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Hans de Goede <hansg@kernel.org>, imx@lists.linux.dev, 
 Israel Cepeda <israel.a.cepeda.lopez@intel.com>,
 Johan Hovold <johan@kernel.org>, 
 Khalil Blaiech <kblaiech@nvidia.com>, linux-arm-kernel@lists.infradead.org, 
 linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, 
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
Subject: Re: [PATCH v2 0/9] i2c: Fix 9 critical and high bugs across I2C bus
 drivers
Message-ID: <axniCDnkOnPp2RCj@zenone.zhora.eu>
References: <20261208163248.1658285-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208163248.1658285-1-lee@kernel.org>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lee,

meanwhile...

> Lee Jones (9):
>   i2c: imx-lpi2c: Clear rx_cmd_buf pointer after freeing in
>     lpi2c_imx_dma_xfer()
>   i2c: qcom-geni: Clear dma_buf pointer after releasing DMA buffer

... I pushed these first two patches to i2c/i2c-fixes while we
sort out the reviews elsewhere.

Thanks,
Andi

>   i2c: sh_mobile: Terminate DMA before freeing bounce buffer in
>     sh_mobile_xfer()
>   i2c: stm32f7: Prevent duplicate execution of
>     stm32f7_i2c_dma_callback()
>   i2c: stm32f7: Allocate smbus_buf separately for DMA safety
>   i2c: usbio: Validate full reply length in split-read loop
>   i2c: amd-mp2: Synchronise IRQ completion with command timeout
>   i2c: mlxbf: Reject zero-length SMBus reads to prevent stack overflow
>   i2c: octeon: Guard to_pci_dev() with dev_is_pci() in
>     octeon_i2c_set_clock()
