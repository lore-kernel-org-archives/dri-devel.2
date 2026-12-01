Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A2D606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:30:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=timsurber.de header.i=@timsurber.de header.a=rsa-sha256 header.s=MBO0001 header.b=itTgwShc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9658A10FFF0;
	Wed,  2 Dec 2026 09:30:38 +0000 (UTC)
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 30E8910E179
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 22:43:04 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jfGBF5gvtz8vQV;
 Tue, 01 Dec 2026 23:43:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=timsurber.de;
 s=MBO0001; t=1796164981;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=907Ih+vsCAS1ABVWULwEE5Q+e23d05p0iE5yVc1rMCo=;
 b=itTgwShcpMvf2mfxw39qvFS+dIx5tKYSdObu+9FyA+nicbyv+oYZh2NH8fL08C4478Mmnb
 jT9REklA28X/LZJvAQPo2swp2DpKtEmjvxy20MjxcOFv9BMMal9C42r8EXW3FwlzS2WiB9
 ZpXVnxfUPsfMUDy5K0zQ8+a8vXqjsFIkzhmFAd0W+MmYkBjHxXKE4TUc7zAb7S8YO5SZlo
 7fUNwVskiQPEu6lJSLUV63YYGt4wNYgzlI/OYMUEbpIuETCYWhr1R/5A/M2tEkaI2iB1TM
 6Y0WfFU1D6JFkOgSHz/DBreXJudJHqVZfdKzed0FgT3uxEgCdwWLoIqTMNTnPg==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of me@timsurber.de designates
 2001:67c:2050:b231:465::202 as permitted sender)
 smtp.mailfrom=me@timsurber.de
From: Tim Surber <me@timsurber.de>
To: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: Tim Surber <me@timsurber.de>, Heiko Stuebner <heiko@sntech.de>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>,
 Andy Yan <andy.yan@rock-chips.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Daniel Stone <daniel@fooishbar.org>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, kernel@collabora.com,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/rockchip: vop2: Reset the AXI master in vop2_enable()
Date: Tue,  1 Dec 2026 23:42:35 +0100
Message-ID: <20261201224240.28157-1-me@timsurber.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <4476d230-aad2-4514-88cc-77535b2e04b2@rock-chips.com>
References: <20261125204511.2867433-1-me@timsurber.de>
 <4476d230-aad2-4514-88cc-77535b2e04b2@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jfGBF5gvtz8vQV
X-Mailman-Approved-At: Wed, 02 Dec 2026 09:30:25 +0000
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chaoyi,

On 11/26/26 03:15, Chaoyi Chen wrote:
> On 11/26/2026 4:45 AM, Tim Surber wrote:
>>  static void vop2_disable(struct vop2 *vop2)
>>  {
>> -	vop2_reset_assert_deassert(vop2, vop2->axi_rst);
>> -
>>  	rockchip_drm_dma_detach_device(vop2->drm, vop2->dev);
>
> This looks great. But what happens if you place
> vop2_reset_assert_deassert() after rockchip_drm_dma_detach_device()?

That works as well. 

Would you prefer it this way?

Best regards,
Tim
