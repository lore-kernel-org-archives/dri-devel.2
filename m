Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B99606A682
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 02:13:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=CxhP1pAF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A4A4110E18A;
	Wed, 30 Dec 2026 02:13:52 +0000 (UTC)
Received: from mail.lucidmail.xyz (mail.lucidmail.xyz [78.46.175.68])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F258C10E18A
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 02:13:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id BD629179D4D; Wed, 30 Dec 2026 03:13:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lucidmail.xyz;
 s=dkim; t=1798596824; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=UVHDRUV0f8JdcMmOfUHAqjW0OuCwchZr9F8XJ9z4Clo=;
 b=CxhP1pAFxD8JwWpqDaKJByxd3ABqTrJdB3FPorSSkCz/xjcdYwyydyCc5HgUkxzwxjOv9f
 7EdbTZNlGMB1dbF0uS+MgYZk8+WNCA51wxh1GLZg3QsabSpqkV4cszl282bXPtF4afunFt
 yDXpZNVniRhQTehZmYH4vFyN2h3EbZrftdWNs52kbCAdZ50plAcRjsf9q6F3AH8yxzUyOE
 LC5bP5OBQnBxxIgpdIXATeVwnLZtwehj7o2Tj0DDuK3TjM4uIajVSsT5TXS7fLLC7fLMUD
 J3HLrjPpEFMAQ5t8rA0+8+vyynII+lXeOAR+mwOTB4dilL8PvfrXBpqiW136NQ==
From: Leonard Widler <leow149@lucidmail.xyz>
To: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>
Cc: sashiko-bot@kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org,
 Samuel Holland <samuel@sholland.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/sun4i: dsi: Handle long responses to DCS reads
Date: Wed, 30 Dec 2026 03:13:42 +0100
Message-ID: <20261230021342.2115302-1-leow149@lucidmail.xyz>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <sashiko-outbox-292226@kernel.org>
References: <20261230011043.2073398-1-leow149@lucidmail.xyz>
 <sashiko-outbox-292226@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,BULK_RE_SUSP_NTLD,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FROM_SUSPICIOUS_NTLD,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,T_PDS_OTHER_BAD_TLD,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 30 Dec 2026, sashiko-bot@kernel.org wrote:
> - [Medium] drm/sun4i: unverified RX_FLAG check in sun6i_dsi_dcs_read()
>   risks regression
> - [Low] drm/sun4i: dead multi-byte loops and CRC bound in
>   sun6i_dsi_dcs_read()
> - [Low] drm/sun4i: missing 0x3f Data Type mask in sun6i_dsi_dcs_read()

All three are valid. In v2, I'll drop the RX flag check, since I can't
test the A31 or the A64. I'll also copy only one byte and mask out the
virtual channel.

I'll wait for other comments before sending it.

Leonard
