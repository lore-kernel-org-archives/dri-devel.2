Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14447606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 07:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=O7sfF+OM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4BA5B10E950;
	Mon,  7 Dec 2026 07:06:38 +0000 (UTC)
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E9EC110E950
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 07:06:32 +0000 (UTC)
Received: from fencepost.gnu.org ([2001:470:142:3::e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <j@gnu.org>)
 id 1xaSnv-00050t-46; Mon, 07 Dec 2026 02:06:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
 s=fencepost-gnu-org; h=MIME-Version:References:Date:In-Reply-To:Subject:To:
 From; bh=GOtCq+VJGlKNJl2029vwLbEUsCRWPgxZ9k69cU58Ul4=; b=O7sfF+OM4l9oAXeQCAV9
 aTj423F24t6VETbkTPK+nF/gD6Crax0EiFhUQma1YI3p5Tzd9ScaZ25HZhJgO4v1BQAZZMXGzgdop
 YCp1XvW7j7md/idFjwG8UW9Q+B8uPmCSlTk8clexD7JWTeUnGOYwNP0iIsdkzSFoR4KeLWWpRVYIR
 0dQ6rH2PGE1j9/yrCbKFx6LMqxxXVh0yPzE9e7fTOwYamNeC70XdCcYDqpu/JI5fNV/4nZlRpHmMf
 emiIfO3VBimQixY/ihhSw7JpCLL4dfKbiIR7mne6toSo/X8agMpuLc3OyacJrIWPeBFdh1Z0sRZhA
 fF66uAYHBuSWiA==;
From: Anush V <j@gnu.org>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v4] drm/fb-helper: Keep blanked outputs off across
 restore, hotplug and pan
In-Reply-To: <sashiko-outbox-253419@kernel.org>
Date: Mon, 07 Dec 2026 12:36:10 +0530
Message-ID: <87pkvdsh7h.fsf@gnu.org>
References: <87y0a1vbsx.fsf@gnu.org> <sashiko-outbox-253419@kernel.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> From: sashiko-bot@kernel.org
> Date: Mon,  7 Dec 2026 06:49:02 +0000

> [Severity: Low]
> Should the kernel-doc comment for drm_fb_helper_set_par() be updated now
> that drm_fb_helper_hotplug_event() no longer calls it?  It still says
> the function is called "later on through the hotplug callback."

Yes, it should end at =E2=80=9Cwhen registering the driver=E2=80=9D. I=E2=
=80=99ll fix it in
the next version, if the maintainers ask for one, or it can be fixed
when the patch is applied as well.
