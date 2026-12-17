Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA61606A33A
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:31:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ffwll.ch header.i=@ffwll.ch header.a=rsa-sha256 header.s=google header.b=hE1H3s2x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A90B10F029;
	Thu, 17 Dec 2026 19:31:18 +0000 (UTC)
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com
 [209.85.128.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8C2AB10F029
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 19:31:12 +0000 (UTC)
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso11132695e9.1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 11:31:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ffwll.ch; s=google; t=1797535871; x=1798140671; darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=bLLpowEm33Jzgj4m9gKacKFeAJXdazAnzraU5w35ieY=;
 b=hE1H3s2xFWz+RdtX8Du5eewYi+Cu5TYjmwiNPi/W78TiBiQkDPbNRMC5BN789X86al
 /o7fmcWOrkp6X9Q51w4PqLrQBM3u+NtQWhuOOvB1ZtsrPC8rvkdUXdkcG2Vegzkv3FMi
 /iezDJkQAVON3Gzv9DdKZrh3RieUcKzOVRDTs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797535871; x=1798140671;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bLLpowEm33Jzgj4m9gKacKFeAJXdazAnzraU5w35ieY=;
 b=kp8kTmF3/AbK2HJPIpcxKQMWWRzxnVjXpTmgVr8oPMPiJvOta+/Hz9ElV8Q8x69jFu
 XB3Kl8sFw12UdFQYTAZWiPD9u0ieKSuqQB0fjHigjuQrxYboA9taDHGgmIMN8TdjxeBR
 Vc/W0ZOHbsIHIMsO5eizbciqRb/HTJFa2ZEzmS9XEhi79xueBLY4PEfgZIuS0a/8QhQ9
 ZT4xlE4WAQtE2vxGNYEzCTPMn833jNtsWnD8PXjeJa9uhosb7mn9880wIQh6Xhq4vOl6
 DyoAjnoCqe3AyhUdmWe9QTKIyPqHgJq13UNgjQOG5KKiJF7rliIu3+kEzedwxIbOQYSL
 Kndg==
X-Forwarded-Encrypted: i=1;
 AL+hErEGqhep4kowl89kIwhS/XzF2oMS3vch/Wo4QKxlqrkiOfyt6/lqeZHTjysjthSWGdHn6JARJgNgBIw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFLTzRuFWVbs5dWm7POSAEYw0TS36G5KHZIv33mA1BU5Im2nOA+
 oWjLhtyTPr+EepviUg9En1YauQocxBkDE5SUl0uzMtVr4LbQlnoH/wNN7DEhtEvRTjs=
X-Gm-Gg: AZFdTZe9QpGSI/lT+RcvU1J8wdPdt8DoH0bdGPeU3MTzjA+8QDN7HVDKziA8S3zoRv7
 L7q4UlbxJ55NQi32cEoEAleQZFxYJ+Ey/Zc0D/2IbNRF+lSj60vLg5K15qgKoHDoR6lTkinkQAG
 rz93ADAeRM7pPCc9cX+nQxHUJwki3Ou6r9j3d18/+qY84PadOED7dArihAhofIsDs/MwAL9kVjw
 OcVp8SmouWKar06W/XuuhAGJHb9SMseSqMVLJqgFVk8btJz98wLSky3MOVluUYRTEiNYI+cZ+u7
 ONcDCWkHK7gjS8+C3UsScD+LUQ9GExGHtCC2GtVJhkzGwIs5OOsNYNVJMMO4Rb3mcuCYtVB3b3S
 6n6dYpeHB0mF/wCQWXhB+qk78yVfbY9f6golnSNlu75ymqmfdIN/iF9C0pMjQHXSnbOixW13h91
 0A0ZiKhoVVtClxcYVPInbzNWT1gUt8dj9eT+57UCjcDRTFbURSETH/MToT6wkElvaltpquS1Nc8
 zh8a/ERi4GCOpyXv+wMjPQhueFXiEiZnR5Mu8zZDl1Y5l00IcL7lZiBF0Jsrw6td4uxlEdtoG19
 yGKrOU8yrzgUE0XKell0r3UzOnkiKLzs9q+ZpYfg4jQvJCVEYaOqumj5AOSViWgujd7DsDf/O0p
 asWFHw63v
X-Received: by 2002:a05:600c:348c:b0:4bc:1bc8:d17b with SMTP id
 5b1f17b1804b1-4bd9e0da087mr53783495e9.29.1797535870858; 
 Thu, 17 Dec 2026 11:31:10 -0800 (PST)
Received: from phenom.ffwll.local ([2a02:168:57f4:0:5485:d4b2:c087:b497])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4ad9a82sm994765e9.3.2026.12.17.11.31.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 11:31:10 -0800 (PST)
Date: Thu, 17 Dec 2026 20:31:08 +0100
From: Simona Vetter <simona.vetter@ffwll.ch>
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, adrianvovk@gmail.com,
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>,
 Jeff Layton <jlayton@kernel.org>, Amir Goldstein <amir73il@gmail.com>,
 Miklos Szeredi <miklos@szeredi.hu>, linux-doc@vger.kernel.org,
 fuse-devel@lists.linux.dev,
 DRI Development <dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH 0/3] fuse: allow to refuse mounts from user namespaces
Message-ID: <ayQ4fEbAKkqCz4TY@phenom.ffwll.local>
References: <20261207-work-fuse-userns_sysctl-v1-0-80c8613af5f9@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-work-fuse-userns_sysctl-v1-0-80c8613af5f9@kernel.org>
X-Operating-System: Linux phenom 7.3.3+deb14-amd64 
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 11:17:01AM +0100, Christian Brauner wrote:
> Unprivileged fuse servers are being used to stall, wedge and deadlock
> core parts of the system and of the kernel itself. This isn't a trickle
> of reports anymore. It's a flood.
> 
> Since 4ad769f3c346 ("fuse: Allow fully unprivileged mounts") anyone who
> can create a user namespace can mount fuse and run a server that simply
> never answers. Every task that touches one of its files then waits for
> as long as the server likes. That's the whole trick and it keeps being
> reused against more and more parts of the system:
> 
> - systemd's security tracker is "keeling over" from reports of fuse
>   file descriptors being sent to system services (cf. [1]). Closing
>   such a file calls into the fuse server and the service hangs until
>   the server answers. systemd is now asking the kernel for ways to stop
>   fuse files from being sent in the first place.
> 
> - We keep fixing kernel locks that are held across user copies one lock
>   at a time because fuse-backed memory can hold them indefinitely, e.g.,
>   a3fdd924d88c ("net/smc: fix sleep-inside-lock in __smc_setsockopt()
>   causing local DoS") and 43c973a0887d ("can: raw, isotp: copy socket
>   options outside of lock_sock()"). This is whack-a-mole.

Well it's anything that might_fault() and in drm I've made a pretty clear
stance that fixing these critical sections for fuse is silly. It's a good
idea for performance/concurrency reasons, where that's justified. But if
we want to do that as a guarantee, we'll have to redesign the subsystem.

So on the series:

Acked-by: Simona Vetter <simona.vetter@ffwll.ch>

> - Suspend fails because tasks waiting on a fuse server refuse to freeze.
>   It doesn't even take a malicious server. One report has logind
>   retrying suspend every ~100 seconds for six hours with the lid closed
>   because an rclone server was waiting on the network (cf. [2]).
>   14cbb72d7595 ("fuse: use freezable wait in fuse_get_req()") was an
>   earlier round of the same problem.
> 
> - sync(2) waited forever on a server that doesn't answer writes until
>   we taught writeback to not wait for fuse at all (f9a49aa302a0,
>   76f9377cd2ab). FUSE_SYNCFS is only sent to privileged servers because
>   an untrusted one "can use it to stall sync() indefinitely"
>   (989db66818a4).
> 
> - Folios a fuse server never lets go of block page migration,
>   compaction, CMA and memory hotunplug. David's conclusion was that "we
>   should advise people from not using unprivileged FUSE if they care
>   about any features that rely on page migration or page reclaim"
>   (cf. [3]).
> 
> - On a system with hung_task_panic set a non-privileged user can panic
>   the machine by tripping the hung task detector with a stuck fuse
>   server (cf. [4]).
> 
> - It's the go-to primitive for widening race windows in exploits.
>   userfaultfd was locked down for exactly that reason, first with
>   vm.unprivileged_userfaultfd and then with UFFD_USER_MODE_ONLY, whose
>   commit already calls fuse "similar to userfaultfd in this respect".
>   Since then the advice is "if you can create unprivileged user
>   namespaces, you can still use FUSE to get an equivalent effect"
>   (cf. [5]).
> 
> This is not acceptable. Not without giving userspace a way to say "I
> don't want unprivileged users to run fuse servers on this system". And
> right now there's no such way.
> 
> Request timeouts don't solve this. They're off by default, they can't
> be made universal because there's no good general timeout value (cf.
> [6]), and they don't cover everything. Fixing every kernel lock that can
> be held across a fault on user memory doesn't scale either. We'll keep
> doing that where it makes sense but we also need a switch.

Personally I think we need the belt&suspenders approach here and also the
timeout (and that maybe by default for unpriviledge fuse mounts). But I
understand that others don't agree here that this is reasonable, I guess
gpu folks are a bit too used to the pain of just having to have a
hangcheck timeout because gpus (at least historically, they're slowly
getting better) just sucked a bit too much for guaranteed request
completion.

Cheers, Sima

> So this adds fs.fuse.userns_mounts_disabled:
> 
> 0: Mounting fuse from a non-initial user namespace is allowed. That's
>    today's behavior and stays the default.
> 
> 1: Mounting fuse from a non-initial user namespace is refused. The
>    admin can switch back to 0.
> 
> 2: Same as 1 but locked. Every write that would change the value fails
>    until reboot.
> 
> Various distros are reconsidering +s on fusermount3 too. Installing a
> setuid helper is a decision a distro or an admin makes. A user namespace
> mount isn't - not without turning user namespaces off completely which
> sucks. It needs no helper at all and it's what's available in every
> rootless container. With this series the admin gets to make that
> decision too.
> 
> [1]: https://lore.kernel.org/r/CAMw=ZnSRLFGrvOQ+sgfebvq9cAg0qAc88P3_RyUJase6Ktqjhw@mail.gmail.com
> [2]: https://lore.kernel.org/r/179455883014.1731541.16877509095558539853@free.fr
> [3]: https://lore.kernel.org/r/1577c4be-c6ee-4bc6-bb9c-d0a6d553b156@redhat.com
> [4]: https://lore.kernel.org/r/CAMHPp_SwH_sq9vCHMyev6QJbtGFkNL5fpX3ZXSHLF4zz0T3_+w@mail.gmail.com
> [5]: https://googleprojectzero.blogspot.com/2021/10/how-simple-linux-kernel-memory.html
> [6]: https://lore.kernel.org/r/CAJfpegv_qh6u+GSFuPp8-PDXLoAqVWwz+kkwXv_zsxyL1PnkPA@mail.gmail.com
> [7]: https://lore.kernel.org/r/CAOssrKf+d3PcHxT-GTfpESONywk9kFanmnzrX4EN=1XUpizFsg@mail.gmail.com
> 
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> ---
> Christian Brauner (3):
>       fuse: allow to refuse mounts from user namespaces
>       fuse: allow to set fs.fuse.userns_mounts_disabled at boot
>       selftests/fuse: add tests for fs.fuse.userns_mounts_disabled
> 
>  Documentation/admin-guide/sysctl/fs.rst            |  25 +
>  fs/fuse/Kconfig                                    |  17 +
>  fs/fuse/cuse.c                                     |   6 +-
>  fs/fuse/fuse_i.h                                   |  12 +
>  fs/fuse/inode.c                                    |  39 +-
>  fs/fuse/sysctl.c                                   |  41 ++
>  .../testing/selftests/filesystems/fuse/.gitignore  |   1 +
>  tools/testing/selftests/filesystems/fuse/Makefile  |   1 +
>  .../filesystems/fuse/fuse_userns_mounts_test.c     | 514 +++++++++++++++++++++
>  9 files changed, 654 insertions(+), 2 deletions(-)
> ---
> base-commit: 5dff0c81e94cd72d52bdfbb6044462c1be10f8d0
> change-id: 20261207-work-fuse-userns_sysctl-a54d9cee46b4
> 

-- 
Simona Vetter
Software Engineer
http://blog.ffwll.ch
