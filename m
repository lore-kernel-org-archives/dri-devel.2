Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECED7606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bm3vsI+7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 50E0B10EF82;
	Wed, 16 Dec 2026 22:48:52 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A61B5112ADE;
 Wed, 16 Dec 2026 22:48:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1B96F6180E;
 Wed, 16 Dec 2026 22:48:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797461325;
 b=MInp1fGBUi71ooy0aSldoQ0tPWdlBc9EP6vN3jxe/UciC6LnEYjObsWOlWoHQhbG4ZL+
 GBYXoEuGI8Sq6JA7sVMkBRALa5Ue+eM/BC4aZph2+fcp5X/UHdf4t874diFssejy1MRE9
 Rcat5irAgOtjSA14w8G1igHfAKIEM+1/aymY4V8sR256RVLBGb3HnrOYMoWJnV+2FxDhv
 1V3aQWqr6qpxrqhhs0ZybJHIDGpXXj1f3/f6rS/kxZfBrrdersByVe2gXeB2CgGBQ5jTz
 WDsFMKE1qcU6kLkHRQr77dTQUYc+aXi4o23/YlGFI6qbsB8jIMdhZS2YUSl+PZ/L/vg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797461325;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=MWPM8Uy4w8WwNiNES8MzW+oeJ/ZfO52CJj/nyr7QhuM=;
 b=WB2h7WKce9UW7j5GWseE15atgJkLmTNguq4KmK8EYWbwiaQBWsVXj5gup0q65MGuL7XT
 v/mJZEPh0/n7/dPlnxq+DFffKyWzXSqIRNLzX2K5e0Om/fn9/rJaVdHjaSuad91dUtX+O
 /0X/KPA/KVG2ep13X0juGlcEKf02yxGHVW4cv5asr/elmR1T4f3eDVTs3nlmgsIJOhwla
 RNwlTjlh5/efp0bDXfrzoHLvVbcR5WmagXBWRiN7G/Zw6nCx2MZFFJ+CNKV6JjFZ21Yj3
 6jUASv1Kfnef/NTT+BWeC2t2cGcVngrww7MyJc1TYEWWtvP9AlrE26me34fuo1+t2RQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 8D05C1F01565;
 Wed, 16 Dec 2026 22:48:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797461325;
 bh=MWPM8Uy4w8WwNiNES8MzW+oeJ/ZfO52CJj/nyr7QhuM=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=Bm3vsI+7VabBXZy8fSvVK6V0M3MtIH+X+Yu2h8vQmtKE0bhTvUApLdowtWGu+dNMV
 tOOF2W59+3EoH7Ie9dFUQoBCJh2hSa9oRmIQmkcXyJZNHTzoQkXnjfdxJ9x5fSCwAr
 XSdxk7r8052DunHomPnYut2dWLpYp5GI6n2JOQRsT5CIg1ip9OWKz6/6vqnHvwzm/C
 q3isx1r3JVkvzde/jEOULiPqs2tVTnU/u/vpRhqg7yNM2MFgdVkLNUGUnWhOMeSenp
 fhcqEPlT+AF3YE8IU9bSE5KIu13y2QXkmTvGEhX04ywFEMNN8byVv/TACs+K3XrPp3
 DOM2hf8A7bwzQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id DE00754967;
 Wed, 16 Dec 2026 22:48:43 +0000 (UTC)
From: Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>
Subject: [PATCH v4 0/2] drm/nouveau: don't wait for fences on bo moves always
Date: Thu, 17 Dec 2026 08:48:31 +1000
Message-Id: <20261217-nouveau-bo-wait-v4-0-7674d52330ab@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XNSw7CIBCA4asY1o4BSh+48h7GBY/BsrAY2qKm6
 d2lXWka4/KfzHwzkR6jx54cdxOJmHzvQ5dD7HfEtKq7Inibm3DKK8aphC6MCdUIOsBD+QGwYc5
 UVhtdliRf3SM6/1zF8yV36/shxNf6ILFl+ttKDBg4URUCBa2ZsaeItlXDwYQbWbDE/wA8A6gdZ
 0ZYmbc2QPEBMLEFCqBQSGy0bBzlNf8C5nl+A+3MlasxAQAA
X-Change-ID: 20261209-nouveau-bo-wait-e81fc6dbcb55
To: Lyude Paul <lyude.paul@maintainer.cc>, 
 Danilo Krummrich <dakr@kernel.org>, David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 Dave Airlie <airlied@redhat.com>, "Thomas H.P. Andersen" <phomes@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1261; i=airlied@redhat.com;
 h=from:subject:message-id;
 bh=NUoBD0xRPYy3Hx0tU3Dt104VBtHXAAbqDlCUqFj1Z1o=;
 b=owEBbQKS/ZANAwAKAQx081l5xIa+AcsmYgBrIxVGtyHyyeU8/fdxt18XXOPRDzGjYYA6XwGLm
 TIckgcQ58yJAjMEAAEKAB0WIQQQptkdobBb0p9t66wMdPNZecSGvgUCayMVRgAKCRAMdPNZecSG
 vg49EACRbcyBE7gUzPTNSjYOaEdkHf08YMjyumTbtAzKDSh2Xi1/KKLzkVS6uKCih6Ppw1ARQBv
 QfIBU/ZhWEfD0ugfIWni6lseQB2DNp/TLdSXaqdVwLN4w9eXdcu2d7vhXMn8FvuTI6+FHrZrMQr
 fEUiVPp7XefUxWIOoM/JTGHcM932iQjOkF9SOTxAVRohpFwmRPAGWFSx4aEzb5ADUwMaFGXh3N9
 +rJSVB/+R8CRudZXyD7BL/Pl4QUGdKTYGv5ILE09kkNG9Ycji7R0P7cT1js0ZxWDoEUYP4wRXAR
 se0RIKr1+eoQA4crYoR1R5SG2J/oXRkddoe0yDKs09dGWmdfvVOGbfujeeebhJJWg2/PJUghgPP
 HCfNcMXOl3ebaly/8/uVXzVUgvdGRnYk3i1IRqmHab5bKz60/T8pL8MHp22Prj4HUSioIHJln6T
 +XAgb1Gn/+zqVLXIrPG4700xXMnPEHpE1wY5INhRyxYKI5aJlLAsT+lnDB6a3TWGIGp/6XqWxTy
 T2XujZmGWDPXaptgguji5lmuBwisHKdOy1eQ9nLxcbCx188KouqI2LyIUz4bW/tHaTBdMg7jHCc
 vdhw9lYjvYgA+tttNnixuTPYjZBob3xPcDwupFLXjZJkBBVyZn6Xgv0tcGTtunDzrVmHp3SF0f6
 aN5ycQRW9/qevnQ==
X-Developer-Key: i=airlied@redhat.com; a=openpgp;
 fpr=10A6D91DA1B05BD29F6DEBAC0C74F35979C486BE
X-Endpoint-Received: by B4 Relay for airlied@redhat.com/default with
 auth_id=1321
X-Original-From: Dave Airlie <airlied@redhat.com>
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
Reply-To: airlied@redhat.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sashiko identified a bug in nv10->40 fence handling while reviewing
fixes for this. That and Moham review identified even more problems.

Fix those and add the completed fix for not waiting for bo moves.

---
Changes in v4:
- fix the old fence paths even more (Sashiko + Moham)
- Link to v3: https://lore.kernel.org/r/20261214-nouveau-bo-wait-v3-0-39e8b98f0272@redhat.com

Changes in v3:
- fix the old fence tile paths (Sashiko)
- add back the wait for software copies (Sashiko)
- Link to v2: https://lore.kernel.org/r/20261209-nouveau-bo-wait-v2-1-ebf21c4d9026@redhat.com

Changes in v2:
- Handle sashiko review, and just ship sync for new bos
- Link to v1: https://lore.kernel.org/r/20261209-nouveau-bo-wait-v1-1-f4634e4071cd@redhat.com

---
Dave Airlie (2):
      drm/nouveau: fix fence handling in the pre-Tesla tiling code
      drm/nouveau: don't wait for buffer idle on every move

 drivers/gpu/drm/nouveau/nouveau_bo.c  | 79 ++++++++++++++++++++++++-----------
 drivers/gpu/drm/nouveau/nouveau_drv.h |  2 +-
 2 files changed, 55 insertions(+), 26 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261209-nouveau-bo-wait-e81fc6dbcb55

Best regards,
-- 
Dave Airlie <airlied@redhat.com>


