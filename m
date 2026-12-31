Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A67E8606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 15:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QkFY5RY/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0EB0810E508;
	Thu, 31 Dec 2026 15:53:12 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1109310E419
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 15:53:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0894060A70;
 Thu, 31 Dec 2026 15:53:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B6E61F000CA;
 Thu, 31 Dec 2026 15:53:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798732383;
 bh=h52dkqlo+7CKSibbSkICK9nUiE2jioyJYq+nLg4na1I=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=QkFY5RY/e9l3L/PWtDL3ZNSWJz97kRX4WNQbe5ctczDNn8tnlh6G7vyTjyMXiqogt
 wm4ugh+giRyu27n+T8xmynogE9tAJG4811H7htU2G1hn3P9E0bHSVrwyoxfyvtEJLI
 h0fA1uBYRv9g+NmtmGKZWehNiEuU8h0sGMbfpBEWdPPT+skgREEVrfd4hRPOpVSCh9
 1JOrWyZwLXl5NPhx/XXLmXGttpRVOCTPgovaHAIxFuP1CSJS/544NdSbuNQYtUnME+
 uX1CB3PbKMtVK9i7xbA6FbiaYj55chou7ITbKXeqSf20EPV7y+aGDQ8dzoaCyrhOtG
 6eZvlnRsB6wRw==
Date: Thu, 31 Dec 2026 09:53:01 -0600
From: Rob Herring <robh@kernel.org>
To: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
Cc: tomeu@tomeuvizoso.net, ogabbay@kernel.org, Frank.Li@nxp.com,
 tzimmermann@suse.de, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] accel: ethosu: Read the NPU ID before configuring AXI
Message-ID: <20261231155301.GA410846-robh@kernel.org>
References: <20261231065259.266496-1-congthanh.ml.2509@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261231065259.266496-1-congthanh.ml.2509@gmail.com>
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 31, 2026 at 01:52:58PM +0700, Nguyen Cong Thanh wrote:
> ethosu_reset() uses the NPU ID to tell a U65 from a U85. On probe,
> ethosu_init() can read the ID only after ethosu_device_resume() has
> enabled the clocks, and that call already runs ethosu_reset(). A U65 is
> then set up as a U85: AXILIMIT0 and AXILIMIT2 get the values meant for
> MEM_ATTR0 and MEM_ATTR2.
> 
> They stay wrong until the next reset, normally the first runtime resume.
> On i.MX93, inferences that read their weights from SRAM hung at the first
> convolution when submitted before that:
> 
>   NPU sched timed out: NPU running, cmdstream offset 0x14c: 0x2
> 
> By default, jobs can hit this before the first runtime suspend. The
> driver sets a 50 ms autosuspend delay. With power/control set to "on"
> before probe, the settings stay wrong until something else resets the
> NPU.
> 
> Set npu_info.id and npu_info.config in ethosu_reset(), before the ID is
> used there, instead of in ethosu_init(). ethosu_reset() also runs on
> every resume, so read the two registers only if npu_info is not filled in
> yet.
> 
> Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>

Applied, thanks.

Rob

