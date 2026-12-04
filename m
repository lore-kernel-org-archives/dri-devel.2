Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBBE4606A32D
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 02:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YkD5sXYt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 387A410E7D7;
	Fri,  4 Dec 2026 02:40:23 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B8F610E554
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 02:40:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8E29962243
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 02:40:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPS id 630691F000C2
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 02:40:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796352015;
 bh=YXhCqVa8ph+xQLmhrsr60uhXNzFLTh/xYU6LOv/wZwM=;
 h=From:To:Subject:Date:In-Reply-To:References;
 b=YkD5sXYt16rYE0zIJ8wtnVCPYMBnGMUjH5pcbAM1q8vEd6UCV2lV9GkgZpxUl0l5J
 bVSw0t6aDmUIMa4PK1BRRMjTZDWMKnQ4mAlMQYRuGetGW63iPt37RSm14K/8EaSPXu
 FnYu9wgM49CuiKKQQCbkdy/eOi5GCAg514SHrG1O77Sc/WtV3lF7SBtMZywB60Xf9F
 NSsUs1E0Aa85AvPNx/DJAEyHZ3n6IqpFGE02jvsIyqWhWanI7gWTwVc9fmxpEIIjBN
 QT0rMrJJPbP8udUqonSiME+W2FYIoGiaHhrIo1/0CWvAouypQOEhVxLEgQsu2k2Iau
 ntGHk1KZENsiA==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix,
 from userid 48)
 id 5F456240040C; Fri,  4 Dec 2026 02:40:15 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: dri-devel@lists.freedesktop.org
Subject: [Bug 222379] [Regression] DisplayPort through an HDMI adapter sends
 signal with limited video range instead of full
Date: Fri, 04 Dec 2026 02:40:15 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_video-dri@kernel-bugs.osdl.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Video(DRI - non Intel)
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: low
X-Bugzilla-Who: adriano.lols@gmail.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_video-dri@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: 
Message-ID: <bug-222379-2300-DuZl9sF0sr@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222379-2300@https.bugzilla.kernel.org/>
References: <bug-222379-2300@https.bugzilla.kernel.org/>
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
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://bugzilla.kernel.org/show_bug.cgi?id=3D222379

--- Comment #1 from Adriano Moura (adriano.lols@gmail.com) ---
Update

Found previous discussion about the issue here:
https://gitlab.freedesktop.org/drm/amd/-/work_items/6134 ([Regression] RX 7=
600
defaults to limited RGB range (washed-out blacks) over HDMI at early boot)

It also affects native HDMI output

Sorry for the noise

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
