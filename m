Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30613606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 05:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkqS2jJH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E4FC10EC99;
	Tue,  1 Dec 2026 05:52:49 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6528E10EC99
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 05:52:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 121814329A;
 Tue,  1 Dec 2026 05:52:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE6471F00897;
 Tue,  1 Dec 2026 05:52:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796104362;
 bh=v6pmjQaTyvJE6msJ53CSXKH6k5W3/66kzI80jIeOiTs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DkqS2jJH13banPGW4tAVxBMHuBZ/DB3fO4sqcLm7rRdb9Ov2EJ+k5jBkB9A503xgi
 t3NBPVeFACLWdw2A2PIhVdMpeiBuR7rMIdv7OuZbrQ4qVK40EXONJnh/aCRKCu1fwr
 gCVM6toqCXZWoKTIHKXCXhfJVh/E79lY/8LR0Pnpxn77eeBOqoUaN8wrbhDp8T5PIu
 olvpJbmqLfVaVxE4klY/BUxBixGidxbeT7WAb2BK0pqIxwDQbWVQfjjasV9/O888oo
 D6PaJjFElCApfJAp6VMMFOqcT54kXiExofnECkwjwfpdpXCj9K+fI5Vqpc5K1VlJhN
 rY07NYn+IiXdQ==
Message-ID: <sashiko-outbox-242642@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v20 1/2] dt-bindings: bridge: Add Lontium
 LT9611C(EX/UXD) MIPI DSI to HDMI driver
To: mohit.dsor@oss.qualcomm.com
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261201-lt9611c-v7-v20-1-fbe0e5581b4f@oss.qualcomm.com>
References: <20261201-lt9611c-v7-v20-0-fbe0e5581b4f@oss.qualcomm.com>
 <20261201-lt9611c-v7-v20-1-fbe0e5581b4f@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 05:52:42 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: bridge: commit subject inaccurately states it adds
  a driver
--

commit 9f4b0267a00ae08ae9a20dbc6682121a445c4baa
Author: Sunyun Yang <syyang@lontium.com>

dt-bindings: bridge: Add Lontium LT9611C(EX/UXD) MIPI DSI to HDMI driver

This commit adds the lontium,lt9611c, lontium,lt9611ex, and
lontium,lt9611uxd compatible strings to the LT9611 device tree binding
schema and disallows port@1 on the single-port LT9611C variant.

> dt-bindings: bridge: Add Lontium LT9611C(EX/UXD) MIPI DSI to HDMI driver

[Severity: Low]
This isn't a bug, but the subject says this patch adds a driver when it
only updates the device tree binding schema to document new LT9611
hardware variants (and commits for this file normally use the
"dt-bindings: display: bridge:" prefix).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-lt9611c-v7=
-v20-0-fbe0e5581b4f@oss.qualcomm.com?part=3D1
