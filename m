Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E60D606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jlZbI628
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E1B7C1127C0;
	Thu,  3 Dec 2026 10:47:53 +0000 (UTC)
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 176C31127BB
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:47:48 +0000 (UTC)
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4bb818d8dcfso71625175e9.3
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 02:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796294866; x=1796899666;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=RJ2SDGnOD1FNa5DXdDSIVE4iSceGLeSclly/ICVhWbY=;
 b=jlZbI6289GIHzqq3QgnzF/FPAJBLApG6114PloJ3FSHEN88OA17GlpvAe+qMV6y3hB
 BKBv32S/Tlyqd5Jwnm/6+ac1nFgapB1drgxLaH1PP5Y8q3H7W7qK2JdqjjT6QzVrxJXt
 j4qOfY9HFBQljjyQkn1kqpb1vAJ9nGbS2tlmOSAJ+8PxrRsw++1S9BysXKlEKuH0qOee
 5GeXdJaUJ6CK0pjLAgkghN+N+PCKRmLlO2fI9LdBtGNqY19Nj4RINNZee/L/fEXoTM56
 hMab0UqNEJ0nWf1BpvratgrI9L46hLpdxuoVQVxtvXw9cu6/bI9s2ygiBKPKfrUQyZX0
 WGTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796294866; x=1796899666;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RJ2SDGnOD1FNa5DXdDSIVE4iSceGLeSclly/ICVhWbY=;
 b=bs3c2LMcO6ERDbsTxhkM3VGvbZJ/19wTCXqdGEAfCyWcVFj6J6dQlUpVhVk0U4M74L
 PbbZi9OcOJL4b+H7ca9SyVGDij9VPCA8m6oGYbnYmpE1+l8MhTh0goBSAEEYnY6hZwh3
 yLtB487ugHnSVmBdmpxCSYxmPKYM7UyYt2pCVh8qOmWbSQKp4AAWKXVGG603RRRK5rGg
 A6rfp7Q3jcfbnFmU3MfRDRiFC49qjLUJLCxNExd7CgBAdsgaS/On7niM9082GzMG8RiM
 XsRp4CryFPlEJq5ZWPZrsiFlid95HJzEWXMwpNqg4bVrIfn05Z9MstvySILFM/9kMcez
 hO0g==
X-Forwarded-Encrypted: i=1;
 AL+hErF4vrIYzOe32hdNXFmdP+hyXj+y9mSfXgrwQYT3NNFyEorY2It7+voxQJ6I3i9PXaFhHi11gsdGx0A=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9d1BvFav8kWw2V/zYXo42e/VFeErIEQglQuYja7i8+S1KIcJ+L
 M0mQK9ItXjvXBf56r0z8w7vba0yp06qGyGjKOs30/EeikCEwFVNN0OqGF1EbB2d6V8vnhKTFeZq
 hQLvOcdWVqhrkhQRs+g==
X-Received: from wmim7.prod.google.com ([2002:a7b:cb87:0:b0:4a1:cf4b:72c2])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:3b0e:b0:4a1:efba:511 with SMTP id
 5b1f17b1804b1-4bb8882508emr895885155e9.35.1796294866102; 
 Thu, 03 Dec 2026 02:47:46 -0800 (PST)
Date: Thu,  3 Dec 2026 10:47:44 +0000
In-Reply-To: <20261130231950.955224-4-dakr@kernel.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261130231950.955224-1-dakr@kernel.org>
 <20261130231950.955224-4-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203104744.2360120-1-aliceryhl@google.com>
Subject: Re: [PATCH v2 3/3] drm/tyr: use ScopeGuard for firmware loading
 cleanup
From: Alice Ryhl <aliceryhl@google.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Alice Ryhl <aliceryhl@google.com>, daniel.almeida@collabora.com,
 airlied@gmail.com, 
 simona@ffwll.ch, lossin@kernel.org, gary@garyguo.net, ojeda@kernel.org, 
 boqun@kernel.org, bjorn3_gh@protonmail.com, a.hindborg@kernel.org, 
 tmgross@umich.edu, tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev, 
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 12:19:37AM +0100, Danilo Krummrich wrote:
> Use ScopeGuard to call vm.kill() when firmware section loading fails.
> Dismiss it on success, replacing the nested closure and explicit error
> check.
>
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
