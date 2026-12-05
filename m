Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E5C606A322
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 04:20:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=qo92B5T+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E164010E51F;
	Sat,  5 Dec 2026 04:20:50 +0000 (UTC)
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com
 [209.85.216.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DBB7410E4BE
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 04:20:43 +0000 (UTC)
Received: by mail-pj1-f42.google.com with SMTP id
 98e67ed59e1d1-3b487f44ee0so1093372a91.0
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 20:20:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=furiosa.ai; s=google; t=1796444443; x=1797049243; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ocoK+31qdN9SEaFDJGZ5gh7yDO+b6ZSvxqW3Y0WGvEo=;
 b=qo92B5T+npiaSCS+eDsqwEeTKPrzAL37khqULK1JqjbYX+uYLXQeqN5Kqp+MkY4Quf
 +tp6itOFDkibnR6VfVO8QajiS8lMulDwGhDqJrCQHOWHB19xVz/kkzDLy6CRR6KUVfgB
 XmQ5XaoZRZGA+Egi1hjGTwsP+ZcqzHt7a6Bbs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796444443; x=1797049243;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ocoK+31qdN9SEaFDJGZ5gh7yDO+b6ZSvxqW3Y0WGvEo=;
 b=ltE0VNsv/9K4VHzeae6Fb/jKnQIX3SAD1LZP9WnbO0Gr00YSFnAdDvgsHAfj/OfwOJ
 5ngfbY8kra4Xg9jFLd+9zMcQ1xTV5OB3115v/0RMnKw50rHI3kKwjcezliEKWf8qk4Yt
 77olGq0CBpmmfBRSE4feFAHYLr/f1jqVu36c8p1M19m5RYQ7Gn2kXMtnsMownZzJjTbB
 e6hvdUsujY8l5ktKC0YpbhDN0//o+B6tNoyovsM7dEoSo4c+X8tMcrH6NmdT50Z4sq7F
 FfXIaY+getx4Gb6AE5qpjRPEmm4II1hdqmTaQdTk2c8jFJDEo/Biv82HtUF9TBEEfcpM
 TbxQ==
X-Gm-Message-State: AB4q+uHb4L5xdqt6gS0Wd3KcDkSjZycx8M3xtmfHqf6ReLQ8hwSSOHYW
 aVNXVyhwcZ+uDZnMXoQdyvC85opXqe4RSQ9tL5tdVrKYIbV38dniI3S0TqZey/9wR80=
X-Gm-Gg: AZFdTZdJzT0yDN2H+HFCh4l3SVY2PNpta/BqC5M+2vZcPXPivTKKQWczFwVnPvIlmQV
 f26FnZIs9wAK4QYMHLIXmy1r09/riAhlQFAE1uGqqVr5enI+M1Sb408ZrIfHAgEyMpDBV8iDAZP
 r3ExOmzeNow1WBGsM2Ei+pf7I9F2DeNl+at2rM/9bx4o99VKdJQNXqEairB4HZxg5CcZ5mwAz4V
 0wsCyyFnavNC6hv4vO/jGequJr7n4yYEqnUnYkFgDfX6qIyp263oaXqcYeocrANsp93VTHj2gzN
 x1ZtOibNIddcFOb0fbzT6yA/KbwBCXI8TN2KO0FxdE9lwm96tpszAV3sW8U0JmXLE0at4qcNrlx
 fqtYwLnttVcKDLl94OJR3It8w3tcaW5YGRDJ7WZzNpPWB7EusL7NhBAiPveAD9wkCqijAMjEXKY
 3zmOxZ4LJtqlecSy778NQAQ7o6uYZNCF3caQjEHYqbo61tBZbIBbB9KjB9pQW09NhkvvjJB2Yg8
 TTSLjq1pcA2FsEefcXkW95AWqa9A2TKTqZ4eCcWkuCMZKnEa15iIILoQHhxJdq3AcYegzZe7bMi
 hsaK3/aD4RHrSbsEuTD1k1t4Uphvu4/ueLmHP7DiPfhknTirbaKHVaq7nm5xlFKPEF+LD18rpe+
 OzmA+V7m2gpKfJjPxFro112DmcFKH+NiWqA==
X-Received: by 2002:a17:90b:5190:b0:3b4:1982:45b4 with SMTP id
 98e67ed59e1d1-3b5e06a450amr3501570a91.57.1796444443328; 
 Fri, 04 Dec 2026 20:20:43 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7843c25sm12385061a91.1.2026.12.04.20.20.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 20:20:43 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Cc: dri-devel@lists.freedesktop.org, kernel-dev@igalia.com,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Danilo Krummrich <dakr@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>,
 Philipp Stanner <phasta@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>
Subject: Re: [PATCH v2 06/10] drm/sched: Disallow initializing entities with
 un-initialized schedulers
Date: Sat,  5 Dec 2026 13:20:34 +0900
Message-ID: <20261205042034.344594-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203140128.6813-7-tvrtko.ursulin@igalia.com>
References: <20261203140128.6813-1-tvrtko.ursulin@igalia.com>
 <20261203140128.6813-7-tvrtko.ursulin@igalia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 02:01:24PM +0000, Tvrtko Ursulin wrote:
> I do not *think* any of the drivers relies on this inverted initialization
> order but it needs more eyes for sure.

accel/rocket can hit this while it probes: rocket_probe() increments
num_cores before drm_sched_init() runs for that core, and
rocket_job_open() lists num_cores schedulers. An open() in that window
succeeds today and returns -EINVAL with this patch.

I reproduced it on a ROCK 5B+ by polling open() while the module loads,
with only this patch's check backported to a 7.2 kernel.

This is for rocket to fix. I'll send a patch.

Thanks,
Sidong
