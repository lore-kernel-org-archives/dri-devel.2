Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB610606A31F
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 07:33:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lF/bQJll
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B657010E053;
	Fri,  1 Jan 2027 07:33:27 +0000 (UTC)
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com
 [74.125.82.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3C55D10E053
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 07:33:22 +0000 (UTC)
Received: by mail-dy1-f180.google.com with SMTP id
 5a478bee46e88-38ab58f2d41so20178762eec.0
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 23:33:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798788801; x=1799393601; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oaFDlDcNM1NMheMA9y4Sp0mJ6egSOa0kcfdYngUTi7Q=;
 b=lF/bQJllFeYN1hDS+X3hw5nqMpFxdQuReqmrMWv5vnyYdMrdUsn6gAV1aSnSUjqKnq
 FSP8BueG4crcRHfw6X9em4StqH2zABa5Ne0gYJO64hiMbV4gvkhvjkU07xzdiYPqjsZw
 GRPloOOxvt6YtLLeu4S8cuprsz97zKY5Usj+8J2cfrFlUJPiY4hOi9V8hScmzYYi+KVa
 GUmepr5YKDiI5NJfNssSgJQ+ewYODwaxkLTXd8laXKJKeNv83nVVnD3Bs1y14++NVS6k
 9hHQFxkYqfMPkUcTNL92iWcUOmf1o7pSOBsxMuwTxMIkjRsFQFlyepDui0c4Y2KpUisu
 PnEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798788801; x=1799393601;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=oaFDlDcNM1NMheMA9y4Sp0mJ6egSOa0kcfdYngUTi7Q=;
 b=2oN2J8ebnE9BwVlHlG9zIDfAbgKTlIEmiXwro5qD4OtADxufC2bYgnD9SSm9mG1Uip
 o0sqHfahxElSkb0RwAZwHpQxRKlZoHkd5zHxmm2fgSX0vHwNCP8mGtxJOzRMe8DRHBmw
 /ZVjbHi6zQ4ZuaTdETJpG2ABnO8c6eOFI9FsePz3IDVZRumo0ZheT81HsKHA9UB/6KVq
 g1QyGZ8OdXc2Q6Lb00DNCp0k3i/rlCSnX4+BmOgmXyagBLW7DG3AnLdo6Aa5ibgDB/Ui
 h0i1C9VDN69AHfkRpXwk1vo18aw7gy/ugCrLO8cBg/PwJWbYdQ1Y6nmF1fWlfBkLmAZp
 NZBg==
X-Forwarded-Encrypted: i=1;
 AL+hErEAZLw3yGezEJ6rTLzQwSlp+BnFMUXpFDDnZiNadr7W1n4/fhvEt679HwpF0tycV2OvL2Rfr8Y6hG0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH6QgS9PNPI++r0p1ed6D5gB6ufapJHtL5J5U0M2pm7RrFlfcpX
 2uZznCprngmXhCZVuu7P/FckJFIZHZPMN7m6UOf3DjmfZZGPBfR+24xp
X-Gm-Gg: AZFdTZcEHPVD5CNMak5tM3MLvVuAVLzP6piEpQz+0wBU5rRuEReFdC2UzQqX6ks7NTj
 a/Y971LvwbYBfXzMAUFTqAlOTMxgyxA3OvsEIcMh/pGhzsjiviTJoQQDmn5d9OPFzi8Ue1XLI3q
 sirNoql2r0GQvQsYfVL9c2dTyCsFjudQr1LTlvaDtZ1XHRtiuKbNROhQbsMzUXE8fdh9jRI1XNx
 Yim2TG413QTRoK/l+2m8RGE50U5zaf4L/oBv6tJhp9WU+EWSZ80WzCumVVAzUZqEBstJczvBduc
 FPsiw8bPoN/EGJdAXXXxEflMvzBzpuZTErxB+QQ4pwyFL2GF94TU7Ie0X7GPAT27bxV7N9NdMcL
 ISi/OrFVYsZGIdDGNffDn+IQTMnoKhdUbhGnJNle+c0Lv4uikiZaMy7EYX782CjlGgzj8j6qNKd
 SgD5HHLVhdcqDYW7Ce7yBvTP+hBx7Wu8DmxxQItdOT5pxEvBhvwouGkCQvs6IH4Onw2FEx9CuO7
 FY2eMK6H+g0VaPE4kVk8Lr0XyNJr0gwgUkDPEOtiJVitSLDamoOTMWGqFFWLeBp0Pe9Tlz/ji+S
 WTRYvb/q0uXXdNswusY5rBYJ7PwiQKeE16M=
X-Received: by 2002:a05:693c:2d92:b0:38d:67fe:f53f with SMTP id
 5a478bee46e88-38d67fef864mr14988159eec.25.1798788801187; 
 Thu, 31 Dec 2026 23:33:21 -0800 (PST)
Received: from dell ([82.117.226.23]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d20786ef2sm72524978eec.7.2026.12.31.23.33.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 23:33:20 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Matthew Brost <matthew.brost@intel.com>,
 Danilo Krummrich <dakr@kernel.org>, Philipp Stanner <phasta@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: =?UTF-8?q?Christian=20K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>,
 dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/sched: stop workqueues after cancelling timeout work
Date: Fri,  1 Jan 2027 15:33:13 +0800
Message-ID: <20270101073313.3621598-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231202943.3226501-1-0xbeac@gmail.com>
References: <20261231202943.3226501-1-0xbeac@gmail.com>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Jan 01, 2027 at 04:29:43AM +0800, Yuansheng Yang wrote:
> @@ -1220,6 +1220,7 @@ void drm_sched_fini(struct drm_gpu_scheduler *sched)
>  
>  	/* Confirm no work left behind accessing device structures */
>  	cancel_delayed_work_sync(&sched->work_tdr);
> +	drm_sched_wqueue_stop(sched);

Self-NAK: please ignore this patch.  work_tdr can still be re-armed
concurrently during teardown, so a second drm_sched_wqueue_stop() does
not close the race.
