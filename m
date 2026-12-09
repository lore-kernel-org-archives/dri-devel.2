Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D4B606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 06:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n/HMiZQ/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6BF1810E40B;
	Wed,  9 Dec 2026 06:36:36 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1811410E40B
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 06:36:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B4B354058F;
 Wed,  9 Dec 2026 06:36:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796798189;
 b=zGwXPiyb+KSdgbL/3fOG534HhurT/zKenPfMBmKc7gUbMLJ5Vl9sMOMV+Rd4HpLs0b93
 BAhxeiQ1dAuAHCk3frclkXWI/0pstXskPT2yW/p7VOKjmJ176/gIbH5NfBhb9LA68MjR2
 GgZcSH7NV9dCSV3UkYlc9XugOw2cql6ksinAyBYVWv41gmKBzgPAkfhsixMSF2FAYSD74
 cmZIQliIqws/2GOHtMwxvwrCcniIq/yaRUWZ4BH5rRKbOZ/mR54OowPxwH9OOueh0ORlr
 ep/QhXdHShAGCDIsXFYBL5/jZIOpYsoG13OcBDbWmNxP4Mep9rxKE0Cdcd/OXkJLqWw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796798189;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=04xmUKm2rKMzHFTmVeDgS+/mAE/9ZfUtCuQA3fgOVhA=;
 b=2f2UDVRPjY9ay0/cdZU7dAgaEb3TJ+KGEtFzbvO/TfguwS1rlZhl1qoKA38DnRthX8ND
 H8ULfBpOVYM5h19suKP2tEfahhLFqM2NU8zd2SiRghsgLUPgBhSEc0o0mRPCRbR8gd/oV
 zsAECWiPiEhMoO9S24vR9GZ4GQzTN9CzdFfnK+/gy5EIu15UxKmafVxK9SccUFmPZHKCB
 jG126rwo3dMvak346T7EyFqTZhjigFEZhxMeGdslONYsdFPQzA8ynifrEuEUroRM4yoGF
 mh8iNZCdzhzNgvb8Vs+CH4O/SjXZJ64BTKTG3th1NUs9v45tebgA7G9iGP7SixNPQmA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id E93021F0092B;
 Wed,  9 Dec 2026 06:36:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796798189;
 bh=04xmUKm2rKMzHFTmVeDgS+/mAE/9ZfUtCuQA3fgOVhA=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=n/HMiZQ/cJ4651wspT7+JYhSri9mAtHXehwK+1CIVQFzL3e70NLTPquKBXJOYuWdx
 19C77GKdYAdiByMVLug91O6zHzcjq/y/TBtChhIxe8rQEod/dYiUHq9gD3v/7RTcyB
 kF6YTQ8Qzh0vVeGJZ2cFNZqFvC38gT6THMPrKAic6B6Dj/tPwob2BFSaw/hAxnNUBD
 Pgq8jRND6LC8VSzDmnqDLMa0vYKJvIJZ/kCqCePBZasx0VkFBO1tHsgSOVfbVfCHcJ
 l+JYNtR11b+lQUwO9vPPAv6FHOKiTaujj7HuxFihrRerX7yGwvWPO0LAOkQSs2nhHB
 BVfkXVV/iVXLA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 4A39951762;
 Wed,  9 Dec 2026 06:36:28 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Subject: [PATCH RFC 0/2] accel/amdxdna: Limit cross-process queries to
 CAP_PERFMON
Date: Wed, 09 Dec 2026 06:36:26 +0000
Message-Id: <20261209-amdxdna-query-perm-v1-0-1eef72bd1564@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAOr2GGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNL3cTclIqUvETdwtLUokrdgtSiXF0LQ3MLs9RUizSzJHMloMaCotS
 0zAqwodFKQW7OSrEQweLSpKzU5BKQcUq1tQDRWnPCewAAAA==
X-Change-ID: 20261209-amdxdna-query-perm-81786ee8f6b7
To: ogabbay@kernel.org, lizhi.hou@amd.com, mamin506@gmail.com
Cc: superm1@kernel.org, linux-kernel@vger.kernel.org, max.zhen@amd.com, 
 dri-devel@lists.freedesktop.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796798186; l=1857;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=SznQ6jJ5FNlPfldoj9p/xvOOkkVkAgBs7dzlhAIL7oU=;
 b=DH7BQTbR/6fiCL1TntZ0b3YEe/KpwYaD0oyNIp5Bfn2CclVINYV0kMfh04NBcEofc+rBM8mg1
 U5PlsXgvt4AAnzDiet7A57aWyn4qxiPm9kL8JqyoBq8GkG99cAXrx7T
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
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
Reply-To: shyckless@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The hardware context queries and the BO usage query of amdxdna return
data about every process that uses the NPU to any user who can open the
accel node: PIDs, command counters, PASIDs, heap and BO memory use, QoS
settings and firmware error state with program counters.

These patches limit the data about other processes to callers with
CAP_PERFMON or CAP_SYS_ADMIN. Other callers only get the data of their
own process. The caller's process is compared through drm_file->pid
rather than client->pid, which is fixed at open time and can be wrong
for inherited or passed file descriptors and after PID reuse.

I'm sending this as an RFC because it changes what existing tools see.
The XRT SHIM uses these queries for its hardware context and memory
usage reports. Unprivileged monitoring processes will no longer see
contexts owned by other processes, including those of the same user,
and a report may then say that no hardware contexts are running while
other processes use the NPU. Privileged queries keep the full device
view. If you would rather allow the same user, or keep the queries open
and limit only some of the fields, I can change that.

Found by code inspection. Compile tested on x86_64 (W=1 and sparse, no
new warnings); I don't have a Ryzen AI NPU, so this is not tested on
hardware.

---
Suyuan Wang (2):
      accel/amdxdna: Only show other processes' hardware contexts with CAP_PERFMON
      accel/amdxdna: Don't report another process's BO usage without CAP_PERFMON

 drivers/accel/amdxdna/aie2_pci.c        | 11 +++++++++++
 drivers/accel/amdxdna/amdxdna_gem.c     |  9 ++++++++-
 drivers/accel/amdxdna/amdxdna_pci_drv.c |  4 +++-
 drivers/accel/amdxdna/amdxdna_pci_drv.h | 14 ++++++++++++++
 include/uapi/drm/amdxdna_accel.h        |  8 ++++++--
 5 files changed, 42 insertions(+), 4 deletions(-)


