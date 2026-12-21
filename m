Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B84606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 20:38:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JsQ3YUEY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2676310EEAF;
	Mon, 21 Dec 2026 20:38:41 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E9ACE10EEB2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 20:38:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 813E441986;
 Mon, 21 Dec 2026 20:38:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E51691F000D9;
 Mon, 21 Dec 2026 20:38:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797885514;
 bh=SthY1zb2gNfsjOOYhP86+aslSNI6DjgfaGeXUqpCgLA=;
 h=Date:Cc:To:From:Subject:References:In-Reply-To;
 b=JsQ3YUEYTtAgaVCyu3IdBIjjCcfjZYInDLoGtoa1zD7f5mXbZViyxk5Z+TX9vYGCZ
 xORfVip4Xg7iXjQ81fMNfZloIcX+cER9+v1pCBYbDVVbqhMtYqw+MQmBDNhAJhnQo8
 L6U3thUbVDFqQAzOQALI4kmE6yyvC4/VusbjiRtEqxu9bzfzIJvlmmJbMPI6GQzcPN
 JXUWmv0OwKrMkhYbmldZ0T7RBuZA9HQSjM/Ac8e6aCEeZ4RX5QYFZhRW7mooOA2k/W
 KyqFngexhaBuO/MBMU+05IcOKZMy3hYg7oEc813V+nGVQue3SN4fZyRt2GFthUzcYi
 3E0I8dD+mVNKg==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 21:38:31 +0100
Message-Id: <DNQP81U048OR.2K5KWHZM9079J@kernel.org>
Cc: "Mark Brown" <broonie@kernel.org>, "Matthew Auld"
 <matthew.auld@intel.com>, "Logatharshan Thothiralingam"
 <Logatharshan.Thothiralingam@amd.com>, "Alex Deucher"
 <alexander.deucher@amd.com>, "DRI" <dri-devel@lists.freedesktop.org>,
 "Linux Kernel Mailing List" <linux-kernel@vger.kernel.org>, "Linux Next
 Mailing List" <linux-next@vger.kernel.org>
To: "David Airlie" <airlied@redhat.com>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: linux-next: build failure after merge of the drm-tip tree
References: <ayk9fVtuh6G5pFE-@sirena.org.uk>
 <CAMwc25qZ+kBxVbpJFaHzDX6fFXPXo8BCast5OkBitHAa08s-EQ@mail.gmail.com>
In-Reply-To: <CAMwc25qZ+kBxVbpJFaHzDX6fFXPXo8BCast5OkBitHAa08s-EQ@mail.gmail.com>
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

On Mon Dec 21, 2026 at 9:34 PM CET, David Airlie wrote:
> I don't think this problem is in drm-tip, but we get a silent merge
> conflict when merging into Linus tree which has to be solved on his
> end.

I think it was, I checked when I received Mark's mail. AFAICS, it was
immidiately fixed by commit eb0220c1e994 ("drm-next merge fix: drop duplica=
te
amdgpu_vm_flush_entities definition") in drm-tip/rerere-cache.
