Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A55606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:51:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PY87Qz9U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6EE2610EC2C;
	Sat,  2 Jan 2027 10:51:32 +0000 (UTC)
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com
 [74.125.82.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 496AB10E4C8
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 15:26:54 +0000 (UTC)
Received: by mail-dy1-f178.google.com with SMTP id
 5a478bee46e88-38aa42d64daso14823140eec.0
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 07:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798817213; x=1799422013; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nnX/ZGed1JS4Rq6yb+f81RrZ26ZkkFvZbj+g5wxHCEE=;
 b=PY87Qz9UTGT/hCHq0Cyi73+NMU5qPjFyJx/vHJLWmopaYf3sPjwCEPTLrnCuGM8z2j
 tPnQjy+Itdhoqvb0H3JQOeo1LuWzkR8RlpcaynlUDwXyztN7NhW7wz5WZbpTda9A/qQC
 fOl/7rC2nycr7LBrt+1wzznfZoUAEVWLdXpvE8O8fPBc5jjJHUE9NCWBgvP0IGAvXNkq
 BZe/UhzgsH18BmxHmp8b9rJmedcvmxM4VA6c4QVCkkFAyrw8VPO1YApyY0KSNJ9QF5nk
 7LlQkXGgG9SoyeZ+LoPj54SeD269b3+7SRXEv8o9gGurj4Pjt9pzlaq0Fe/ffbqp3IRW
 N2wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798817213; x=1799422013;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nnX/ZGed1JS4Rq6yb+f81RrZ26ZkkFvZbj+g5wxHCEE=;
 b=bymDhb8wCC29ZqbX++ccbwPAvDdJ3FHCU2ej1W5OlP0DbJm98h7W7oQlQpD0FZBt79
 OaVRYoX6SZBg1n16Bsu1cyGrR9IxSsKVGi4HzvKuQO/IOJW/VRSgIXrIXy1wphgbnuva
 0FyLCNMEVg58p7mX7nhPUARhYlI/VZhzI3VxDg11v8KHRz3PljtUyZ/88jHDu1KHl888
 o/C3he3OjziVZAIXUZTtUZQeGv8RcL61PVSnpl820e0Not0zb1aQHruIyqMItSUA+JYl
 Lfm74IRYXjzNmt6wXBTyn0Vwthf1vnu/FSgcvunZmdV1/qdEZOfDjfUAmnuDfSNfbnm5
 RYpw==
X-Forwarded-Encrypted: i=1;
 AL+hErFq+ZGug80sWVtd5s1HsO+Y7oF1TdKrnB9+2/CehJ00ToBeLV4uP12xx2PN3WfS17HNH0XdBv5U4es=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEKMTjv91QpSjwnRzEpxsjLi+MojF0L5YcgqHxcOhgjbel09/yQ
 dkjxQJ7WUsYTvRBtNlZXhtM89MIves3u+KqL5rWJ91yd69JAVBWVCr1B
X-Gm-Gg: AZFdTZcG46w72TdmeKCSyzp185ZhubUDLkBx8h2rj0C0NDGnz0pdYbZ9qC/GEBhrycR
 uSaOGvSGhUJBevSfLrskorxcxNOVVhfcMt4a/7JFHvSfnSqnJUlliS53ax3vMg9T2JsaoN+XMqF
 TQ93xrhXQJWSGNfInft6DOnLA915/57r5stYeU+wGh5pfBnHVpPSaEyz27khq8ZH86mM5EsKoka
 9MK71EOjklca/DnLFLlkjyOXshVYahfd5c24L8yvA7nMCtNQnDeGRkZjrHZm5kz6w6/3Sk2vewq
 bVPpM4JB7t7PT25fzIrUW2IamNz2wp3yi+gTXogEC5x6z1DO2u6VtUKvVl2aZ5UhjyWs89KkE0c
 MzC6KzaumCWr2e6NAJQ+PLfdTI6oTYVEMieJC0Qi1rXJPuroPDDBFRAYRr1+/g1XC+HyU1jYyQ6
 63xW+cV9S1H6h+Zq6gwPNyMA0DKVeFwHMJYJzkxq0vrI40EHvVLJPnLKJ+x8Lcm2qO6sFz6q0hx
 FB9X0y5jCfnV50q8JztVFVD8GO74/x8GG7osmxJY71j0gCo+k/OIKU6yznIWC8I5LLPwUjEI09I
 EaptoKY5bPX0NJIAyWt7jqSQ66JTnmzEAMRPudVLZGJLT7W5uqD2NwDF3OUv63UYwoGbsaCTqFt
 aQZecCtD+OZTeznPCB0r8hqjArf4tjPhA2DGoOA==
X-Received: by 2002:a05:7300:6d23:b0:38d:19f9:e12f with SMTP id
 5a478bee46e88-38d19f9e351mr36787760eec.23.1798817213322; 
 Fri, 01 Jan 2027 07:26:53 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net
 ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d153e04ddsm100863253eec.1.2027.01.01.07.26.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 07:26:52 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Sidong Yang <sidong.yang@furiosa.ai>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>, Igor Paunovic <royalnet026@gmail.com>,
 Arun Iyengar <aiyengar1990@gmail.com>, Gyeyoung Baek <gye976@gmail.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/rocket: Tear the device down after the devres of
 the last core
Date: Fri,  1 Jan 2027 20:56:45 +0530
Message-ID: <20270101152618.a614ac682bdf78c4@lapis-mainline>
In-Reply-To: <20261231140309.521956-1-sidong.yang@furiosa.ai>
References: <20261230104711.12a127184be9-utsavbalar1231@gmail.com>
 <20261231140309.521956-1-sidong.yang@furiosa.ai>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:58 +0000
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sidong,

Thanks for looking.

On Thu, Dec 31, 2026 at 11:03:09PM +0900, Sidong Yang wrote:
> On top of it, this function has to take
> rocket_cores_lock as well. rocket_probe() already holds that lock, so
> devm_add_action_or_reset() would then deadlock if it fails and calls the
> action directly.

Right. v2 has no devres action. Each core's devres go into a group that
rocket_probe() releases on error and rocket_remove() releases, both
under the lock, so nothing takes it a second time. The lock follows
Arun's and is now patch 1, because Sashiko also found that two cores
unbinding at once can tear the device down twice.

> My "Count a core only after it is initialized" [2] conflicts here too.

With v2 that is one hunk in the error path of rocket_probe(): your lines
stay, plus the devres_release_group() call before the num_cores check. I
will rebase if yours goes in first.

Thanks,
Utsav
