Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9CD7606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kcFXa298
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2363210E114;
	Mon, 21 Dec 2026 12:42:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9506810E114
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 12:42:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4983F446EC
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 12:42:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPS id 2E0541F000DA
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 12:42:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797856946;
 bh=S7aL91/1V4t131HGMiTOBQYG4Xc6rWhUuR2lMnhEMqg=;
 h=From:To:Subject:Date:In-Reply-To:References;
 b=kcFXa298nuxryM0lZdE04Xf+5F5oWNaFaHiKzaukV1L+GYXkEpVvkUIzdPeE3WDL/
 G7GezSBAd3Bbwx1hZYgVVe7gVFUIQtFX4YhDnSaLHnhMmJ2lTVx2vpbjiqy7DEeqiB
 B1mPuuxz9LP7Ya/HU7b7MRIDwHJ8FXAM+In8Z4pElOL4xiutQ+QYvISrl1im8hnh+G
 PUQspiKiRbh6OQwrPLxOupwiXT2xNp/iYgQoFg5EGrRNJplZ78euXjgkngnUqo6mXN
 J1bBL6WUKgjuDXanbf2SzEsYrHYathGK6U90lq0/eYYnEBdTajZRarQWET8wHeO7Xl
 3E0gzobYzQRQw==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix,
 from userid 48)
 id 2AA00240069F; Mon, 21 Dec 2026 12:42:26 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: dri-devel@lists.freedesktop.org
Subject: [Bug 222451] amdgpu: backlight actual_brightness does not match
 requested brightness (custom brightness curve) + 'failed to write reg' errors
 after 7.3.4 -> 7.3.9 on Ryzen 5 7530U
Date: Mon, 21 Dec 2026 12:42:26 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_video-dri@kernel-bugs.osdl.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Video(DRI - non Intel)
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: aros@gmx.com
X-Bugzilla-Status: RESOLVED
X-Bugzilla-Resolution: ANSWERED
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_video-dri@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: bug_status resolution
Message-ID: <bug-222451-2300-GFXyU7elJs@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222451-2300@https.bugzilla.kernel.org/>
References: <bug-222451-2300@https.bugzilla.kernel.org/>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Bugzilla-URL: https://bugzilla.kernel.org/
Auto-Submitted: auto-generated
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://bugzilla.kernel.org/show_bug.cgi?id=3D222451

Artem S. Tashkinov (aros@gmx.com) changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
             Status|NEW                         |RESOLVED
         Resolution|---                         |ANSWERED

--- Comment #1 from Artem S. Tashkinov (aros@gmx.com) ---
Repost here https://gitlab.freedesktop.org/drm/amd/-/issues

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
